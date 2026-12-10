import DkLaw.Basic
import DkLaw.D.A20190081729
import DkLaw.D.A20250129829

namespace DkLaw.C.A20150057330
open DkLaw

def extRefs_A20190081729_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20190081729", "49", 0⟩, ⟨"§ 8, stk. 2", "A20190081729", "51", 0⟩]
def expectedExtFaults_A20190081729_0 : List ParaFault := []
theorem ext_verified_A20190081729_0 : checkExtParaRefsTo DkLaw.D.A20190081729.law extRefs_A20190081729_0 = expectedExtFaults_A20190081729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250129829", "487", 0⟩, ⟨"§ 7, stk. 1", "A20250129829", "247", 0⟩, ⟨"§ 7, stk. 2", "A20250129829", "598", 2⟩, ⟨"§ 7, stk. 2", "A20250129829", "599", 0⟩, ⟨"§ 7, stk. 3", "A20250129829", "590", 0⟩, ⟨"§ 7, stk. 3", "A20250129829", "591", 0⟩, ⟨"§ 8, stk. 1", "A20250129829", "487", 0⟩, ⟨"§ 8, stk. 1", "A20250129829", "247", 0⟩, ⟨"§ 8, stk. 3", "A20250129829", "598", 2⟩, ⟨"§ 8, stk. 3", "A20250129829", "599", 0⟩, ⟨"§ 9, stk. 1", "A20250129829", "487", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20150057330
