import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240028029
import DkLaw.D.A20260080829

namespace DkLaw.C.B20230105405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 14", "A20140045929", "5", 0⟩, ⟨"§ 15", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240028029", "82", 0⟩, ⟨"§ 2, stk. 2", "A20240028029", "96", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260080829", "74 m", 0⟩, ⟨"§ 2, stk. 2", "A20260080829", "77 a", 0⟩, ⟨"§ 2, stk. 2", "A20260080829", "84", 6⟩, ⟨"§ 2, stk. 2", "A20260080829", "46", 2⟩, ⟨"§ 2, stk. 2", "A20260080829", "46", 4⟩, ⟨"§ 9, stk. 1", "A20260080829", "57", 2⟩, ⟨"§ 10, stk. 1", "A20260080829", "74 m", 17⟩, ⟨"§ 10, stk. 1", "A20260080829", "74 o", 2⟩, ⟨"§ 11", "A20260080829", "47", 0⟩, ⟨"§ 12", "A20260080829", "47", 0⟩, ⟨"§ 19", "A20260080829", "86", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "46", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 k", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 m", 19⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 o", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "79", 2⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 10, stk. 1", "A20260080829 § 74 m, stk. 17", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260080829 § 74 m, stk. 19", "stk_out_of_range"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20230105405
