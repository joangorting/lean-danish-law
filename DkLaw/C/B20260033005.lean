import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260033005
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1", "A20260080829", "85 e", 4⟩, ⟨"§ 1", "A20260080829", "86", 1⟩, ⟨"§ 1", "A20260080829", "86", 2⟩, ⟨"§ 1", "A20260080829", "86", 12⟩, ⟨"§ 1", "A20260080829", "87 a", 3⟩, ⟨"§ 1", "A20260080829", "87 b", 3⟩, ⟨"§ 1", "A20260080829", "11", 7⟩, ⟨"§ 2, stk. 1", "A20260080829", "85 e", 4⟩, ⟨"§ 2, stk. 1", "A20260080829", "86", 1⟩, ⟨"§ 2, stk. 1", "A20260080829", "86", 2⟩, ⟨"§ 2, stk. 1", "A20260080829", "86", 12⟩, ⟨"§ 2, stk. 1", "A20260080829", "87 a", 3⟩, ⟨"§ 2, stk. 1", "A20260080829", "87 b", 3⟩, ⟨"§ 2, stk. 1", "A20260080829", "11", 7⟩, ⟨"§ 5, stk. 1", "A20260080829", "47", 2⟩, ⟨"§ 5, stk. 3", "A20260080829", "85 e", 4⟩, ⟨"§ 5, stk. 3", "A20260080829", "11", 7⟩, ⟨"§ 10, stk. 1", "A20260080829", "85 e", 4⟩, ⟨"§ 10, stk. 1", "A20260080829", "11", 7⟩, ⟨"§ 17, stk. 3", "A20260080829", "87 a", 3⟩, ⟨"§ 17, stk. 3", "A20260080829", "87 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "85 e", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "86", 9⟩, ⟨"Indledning (hjemmel)", "A20260080829", "86", 10⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 1", "A20260080829 § 11", "repealed_para"⟩, ⟨"§ 2, stk. 1", "A20260080829 § 11", "repealed_para"⟩, ⟨"§ 5, stk. 3", "A20260080829 § 11", "repealed_para"⟩, ⟨"§ 10, stk. 1", "A20260080829 § 11", "repealed_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260033005
