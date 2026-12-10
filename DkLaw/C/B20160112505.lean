import DkLaw.Basic
import DkLaw.D.A20250174129
import DkLaw.D.B20260058905

namespace DkLaw.C.B20160112505
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250174129", "51 a", 0⟩, ⟨"§ 2, stk. 1", "A20250174129", "51 a", 0⟩, ⟨"§ 2, stk. 1", "A20250174129", "1", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_B20260058905_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20260058905", "36", 0⟩]
def expectedExtFaults_B20260058905_0 : List ParaFault := []
theorem ext_verified_B20260058905_0 : checkExtParaRefsTo DkLaw.D.B20260058905.law extRefs_B20260058905_0 = expectedExtFaults_B20260058905_0 := by decide +kernel

end DkLaw.C.B20160112505
