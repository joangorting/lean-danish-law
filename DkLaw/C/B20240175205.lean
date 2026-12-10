import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20250103129
import DkLaw.D.A20260001329

namespace DkLaw.C.B20240175205
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 13", "A20120010129", "3", 0⟩, ⟨"§ 27", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 13", "A20250103129", "28", 0⟩, ⟨"§ 27", "A20250103129", "28", 0⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 13", "A20260001329", "42", 0⟩, ⟨"§ 27", "A20260001329", "42", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20240175205
