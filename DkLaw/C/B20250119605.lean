import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260079329

namespace DkLaw.C.B20250119605
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 28", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 5", "A20260079329", "16", 0⟩, ⟨"§ 5", "A20260079329", "19", 0⟩, ⟨"§ 6", "A20260079329", "31", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20250119605
