//! API keys live in the OS credential store (Windows Credential Manager,
//! macOS Keychain, Linux kernel keyring), never in `SQLite` or logs.

use std::collections::HashMap;
use std::sync::Mutex;

const SERVICE: &str = "acc-telemetry";

/// Where secrets are kept.
pub trait SecretStore: Send + Sync {
    /// # Errors
    /// Store errors.
    fn get(&self, name: &str) -> anyhow::Result<Option<String>>;
    /// # Errors
    /// Store errors.
    fn set(&self, name: &str, value: &str) -> anyhow::Result<()>;
    /// # Errors
    /// Store errors.
    fn delete(&self, name: &str) -> anyhow::Result<()>;
}

/// The OS credential store.
#[derive(Debug, Default)]
pub struct Keyring;

impl SecretStore for Keyring {
    fn get(&self, name: &str) -> anyhow::Result<Option<String>> {
        match keyring::Entry::new(SERVICE, name)?.get_password() {
            Ok(v) => Ok(Some(v)),
            Err(keyring::Error::NoEntry) => Ok(None),
            Err(e) => Err(e.into()),
        }
    }

    fn set(&self, name: &str, value: &str) -> anyhow::Result<()> {
        Ok(keyring::Entry::new(SERVICE, name)?.set_password(value)?)
    }

    fn delete(&self, name: &str) -> anyhow::Result<()> {
        match keyring::Entry::new(SERVICE, name)?.delete_credential() {
            Ok(()) | Err(keyring::Error::NoEntry) => Ok(()),
            Err(e) => Err(e.into()),
        }
    }
}

/// In-memory secrets (tests).
#[derive(Debug, Default)]
pub struct MemorySecrets(Mutex<HashMap<String, String>>);

impl SecretStore for MemorySecrets {
    fn get(&self, name: &str) -> anyhow::Result<Option<String>> {
        Ok(self.0.lock().map_err(|e| anyhow::anyhow!("{e}"))?.get(name).cloned())
    }

    fn set(&self, name: &str, value: &str) -> anyhow::Result<()> {
        self.0.lock().map_err(|e| anyhow::anyhow!("{e}"))?.insert(name.to_owned(), value.to_owned());
        Ok(())
    }

    fn delete(&self, name: &str) -> anyhow::Result<()> {
        self.0.lock().map_err(|e| anyhow::anyhow!("{e}"))?.remove(name);
        Ok(())
    }
}

/// Secret name of a provider's API key.
#[must_use]
pub fn api_key_name(provider_id: &str) -> String {
    format!("api-key:{provider_id}")
}
