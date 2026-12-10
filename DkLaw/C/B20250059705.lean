import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20160171530
import DkLaw.D.A20240014729

namespace DkLaw.C.B20250059705
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 15, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 15, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240014729", "38", 3⟩, ⟨"§ 5, stk. 2", "A20240014729", "38", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "38", 6⟩, ⟨"Indledning (hjemmel)", "A20240014729", "38 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20240014729 § 38", "repealed_para"⟩, ⟨"§ 5, stk. 2", "A20240014729 § 38", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20240014729 § 38", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20240014729 § 38 a", "missing_para"⟩]
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20250059705
