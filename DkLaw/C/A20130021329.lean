import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20130021329
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250129429", "12", 0⟩, ⟨"§ 20, stk. 1", "A20250129429", "12", 0⟩, ⟨"§ 20, stk. 1", "A20250129429", "15", 0⟩, ⟨"§ 29 f", "A20250129429", "15", 0⟩, ⟨"§ 29 p", "A20250129429", "15", 0⟩, ⟨"§ 29 x, stk. 1", "A20250129429", "15", 0⟩, ⟨"§ 33, stk. 1", "A20250129429", "12", 0⟩, ⟨"§ 34, stk. 1", "A20250129429", "76 a", 0⟩, ⟨"§ 58, stk. 3", "A20250129429", "97 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250129829", "802", 4⟩, ⟨"§ 7, stk. 1", "A20250129829", "803", 2⟩, ⟨"§ 11, stk. 2", "A20250129829", "805", 2⟩, ⟨"§ 13 f", "A20250129829", "169", 0⟩, ⟨"§ 13 f", "A20250129829", "172", 0⟩, ⟨"§ 50, stk. 3", "A20250129829", "730", 0⟩, ⟨"§ 50, stk. 3", "A20250129829", "732", 0⟩, ⟨"§ 50, stk. 3", "A20250129829", "741", 0⟩, ⟨"§ 51", "A20250129829", "807 c", 0⟩, ⟨"§ 56, stk. 5", "A20250129829", "741", 0⟩, ⟨"§ 60", "A20250129829", "969", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20130021329
