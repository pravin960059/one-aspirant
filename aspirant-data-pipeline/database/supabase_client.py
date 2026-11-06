import os
from typing import Optional, Dict, Any

class SupabaseClientWrapper:
    """
    Manages connection to Supabase PostgreSQL database.
    Supports live API queries and transactions, with graceful fallback to offline mode.
    """

    def __init__(self, supabase_url: Optional[str] = None, supabase_key: Optional[str] = None):
        self.url = supabase_url or os.getenv("SUPABASE_URL")
        self.key = supabase_key or os.getenv("SUPABASE_SERVICE_ROLE_KEY") or os.getenv("SUPABASE_ANON_KEY")
        self.client = None
        self.is_connected = False

        if self.url and self.key:
            try:
                from supabase import create_client
                self.client = create_client(self.url, self.key)
                self.is_connected = True
                print(f"[SupabaseClient] Connected to: {self.url}")
            except Exception as e:
                print(f"[SupabaseClient] Failed to initialize Supabase client: {e}")

    def insert_record(self, table: str, data: Dict[str, Any]) -> Optional[Dict[str, Any]]:
        """Inserts a single record into a Supabase table."""
        if not self.is_connected or not self.client:
            return None
        try:
            res = self.client.table(table).insert(data).execute()
            return res.data
        except Exception as e:
            print(f"[SupabaseClient] Error inserting into {table}: {e}")
            return None

    def upsert_record(self, table: str, data: Dict[str, Any], on_conflict: str) -> Optional[Dict[str, Any]]:
        """Upserts a record into a Supabase table."""
        if not self.is_connected or not self.client:
            return None
        try:
            res = self.client.table(table).upsert(data, on_conflict=on_conflict).execute()
            return res.data
        except Exception as e:
            print(f"[SupabaseClient] Error upserting into {table}: {e}")
            return None

