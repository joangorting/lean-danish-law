import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260011829
import DkLaw.D.A20260098229

namespace DkLaw.C.A20130060330
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4", "A20250129429", "70", 0⟩, ⟨"§ 4", "A20250129429", "74 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4", "A20260011829", "125", 0⟩, ⟨"§ 4", "A20260011829", "126", 0⟩, ⟨"§ 4", "A20260011829", "127", 0⟩, ⟨"§ 4", "A20260011829", "125", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260098229", "90", 2⟩, ⟨"§ 5, stk. 2", "A20260098229", "90", 3⟩, ⟨"§ 5, stk. 2", "A20260098229", "90", 4⟩, ⟨"§ 5, stk. 2", "A20260098229", "91", 2⟩, ⟨"§ 5, stk. 2", "A20260098229", "91", 3⟩, ⟨"§ 5, stk. 2", "A20260098229", "91", 4⟩, ⟨"§ 5, stk. 2", "A20260098229", "92", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := [⟨"§ 5, stk. 2", "A20260098229 § 90, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.A20130060330
