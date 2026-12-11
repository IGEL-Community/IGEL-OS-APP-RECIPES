THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

# [Popsicle](https://github.com/pop-os/popsicle)

Linux utility for flashing multiple USB devices in parallel.

- Obtain Popsicle AppImage and zip it up - [Popsicle Releases](https://github.com/pop-os/popsicle/releases)

- Zip file into `Popsicle.AppImage.zip`

**NOTE:** Packed and tested with `Popsicle_USB_Flasher-1.3.3-x86_64.AppImage`

## Docker for 1.12.0 Popsicle Native GTK3 AppImage Builder

- Unzip `docker-popsicle-builder-gtk.zip`

- Run `chmod +x *.sh` then `./build.sh 1.12.0` (or `./build.sh` for latest).  Requires Docker, internet access during build, x86_64, and sufficient disk/RAM.  The builder copies the exact libcosmic checkout resolved by upstream Cargo.lock, changes Popsicle from xdg-portal to rfd and rfd from xdg-portal to gtk3, updates Cargo.lock for the modified dependency graph and checks resolved features.  GTK libraries and runtime resources are staged in the AppImage. No portal daemon is installed or started by the launcher. Host UDisks2, system D-Bus, authorization, graphics and compatible glibc remain necessary. Run as desktop user.

- Output: `output/Popsicle_USB_Flasher-1.12.0-gtk-x86_64.AppImage`.  Test Choose Image and Cancel on a host without a portal; then test with a spare USB.  This is an experimental build: full compilation and GUI runtime are not verified.  If upstream changes its feature declarations, the patch fails explicitly.

- Revision 2: removes the portal-specific disk-image filter registration before compilation. The GTK chooser displays all files; select only ISO/IMG disk images.  This avoids relying on an unverified replacement FileFilter method. The patch fails explicitly if the upstream filter registration differs from expectations.