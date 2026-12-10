import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260003605
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 10, stk. 5", "A20140045929", "5", 0⟩, ⟨"§ 14, stk. 3", "A20140045929", "5", 0⟩, ⟨"§ 19, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20260080829", "46", 2⟩, ⟨"§ 8, stk. 1", "A20260080829", "46", 4⟩, ⟨"§ 8, stk. 2", "A20260080829", "30", 0⟩, ⟨"§ 8, stk. 2", "A20260080829", "1", 0⟩, ⟨"§ 10, stk. 1", "A20260080829", "77", 10⟩, ⟨"§ 12, stk. 1", "A20260080829", "46", 6⟩, ⟨"§ 12, stk. 1", "A20260080829", "85 e", 1⟩, ⟨"§ 12, stk. 1", "A20260080829", "85 e", 4⟩, ⟨"§ 13, stk. 1", "A20260080829", "74 m", 0⟩, ⟨"§ 13, stk. 1", "A20260080829", "75", 5⟩, ⟨"§ 13, stk. 2", "A20260080829", "86", 4⟩, ⟨"§ 13, stk. 2", "A20260080829", "86", 3⟩, ⟨"§ 13, stk. 3", "A20260080829", "86", 2⟩, ⟨"§ 17, stk. 1", "A20260080829", "86", 5⟩, ⟨"§ 17, stk. 2", "A20260080829", "57", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "79", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "85 e", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "86", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "89", 3⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 8, stk. 2", "A20260080829 § 1", "repealed_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260003605
