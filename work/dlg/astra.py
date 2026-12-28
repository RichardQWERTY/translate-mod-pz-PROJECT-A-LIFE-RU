"""One shared model for UI, dialogue, QA and radio. Authentication belongs to OpenCode."""
import json
import subprocess

MODEL = {"providerID": "deepseek", "id": "deepseek-flash"}


def call_api(messages):
    """Stateless text generation via the signed-in OpenCode service. No agent/tools."""
    prompt = "\n\n".join(m["content"] for m in messages)
    body = json.dumps({"model": MODEL, "prompt": prompt}, ensure_ascii=False)
    result = subprocess.run(["opencode", "api", "experimental.generate.text", "--data", body],
                            capture_output=True, encoding="utf8", timeout=420)
    if result.returncode:
        raise RuntimeError((result.stdout or result.stderr).strip()[:400])
    return json.loads(result.stdout)["data"]["text"].strip()
