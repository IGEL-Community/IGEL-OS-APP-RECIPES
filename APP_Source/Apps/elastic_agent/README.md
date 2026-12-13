THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

# Elastic Agent

Elastic Agent - single, unified way to add monitoring for logs, metrics, and other types of data to a host.

## [Download Elastic Agent](https://www.elastic.co/downloads/elastic-agent) DEB file and rename as `elastic-agent-amd64.deb`

Tested with: `elastic-agent-9.5.7-amd64.deb`

## [Fleet and Elastic Agent Guide](https://www.elastic.co/docs/reference/fleet)

## [Fleet Release Notes](https://www.elastic.co/docs/release-notes/fleet)

## Profile Settings to Enroll Elastic Agent

- Fleet URL
- Fleet Enrollment Token

## Files the registration and setup information is stored in

```bash
/var/lib/elastic-agent/
├── elastic-agent.yml     # Main configuration
├── fleet.enc             # Encrypted Fleet credentials/config
```
