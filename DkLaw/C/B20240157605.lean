import DkLaw.Basic
import DkLaw.D.A20200188029
import DkLaw.D.A20260011829

namespace DkLaw.C.B20240157605
open DkLaw

def extRefs_A20200188029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20200188029", "6", 0⟩]
def expectedExtFaults_A20200188029_0 : List ParaFault := []
theorem ext_verified_A20200188029_0 : checkExtParaRefsTo DkLaw.D.A20200188029.law extRefs_A20200188029_0 = expectedExtFaults_A20200188029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260011829", "105", 0⟩, ⟨"§ 6, stk. 3", "A20260011829", "108", 0⟩, ⟨"§ 6, stk. 3", "A20260011829", "110", 0⟩, ⟨"§ 6, stk. 3", "A20260011829", "115", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20240157605
