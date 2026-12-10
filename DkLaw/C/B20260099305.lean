import DkLaw.Basic
import DkLaw.D.A20210180729
import DkLaw.D.A20210180829
import DkLaw.D.A20240116229
import DkLaw.D.A20250032129
import DkLaw.D.A20250033129
import DkLaw.D.A20260063929

namespace DkLaw.C.B20260099305
open DkLaw

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20210180729", "3 a", 3⟩, ⟨"§ 1, stk. 2", "A20210180729", "3 a", 4⟩, ⟨"§ 1, stk. 2", "A20210180729", "3 a", 5⟩, ⟨"§ 1, stk. 2", "A20210180729", "3 a", 6⟩, ⟨"§ 1, stk. 4", "A20210180729", "10 a", 1⟩, ⟨"Indledning (hjemmel)", "A20210180729", "3 a", 8⟩, ⟨"Indledning (hjemmel)", "A20210180729", "3 a", 9⟩, ⟨"Indledning (hjemmel)", "A20210180729", "3 a", 10⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20210180729 § 3 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210180729 § 3 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210180729 § 3 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210180729 § 3 a", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20210180729 § 10 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20210180729 § 3 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20210180729 § 3 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20210180729 § 3 a", "missing_para"⟩]
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20210180829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210180829", "1", 0⟩, ⟨"§ 1, stk. 2", "A20210180829", "8 a", 3⟩, ⟨"§ 1, stk. 2", "A20210180829", "8 a", 4⟩, ⟨"§ 1, stk. 2", "A20210180829", "8 a", 5⟩, ⟨"§ 1, stk. 2", "A20210180829", "8 a", 6⟩, ⟨"Indledning (hjemmel)", "A20210180829", "8 a", 8⟩, ⟨"Indledning (hjemmel)", "A20210180829", "8 a", 9⟩, ⟨"Indledning (hjemmel)", "A20210180829", "8 a", 10⟩]
def expectedExtFaults_A20210180829_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20210180829 § 8 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210180829 § 8 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210180829 § 8 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210180829 § 8 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20210180829 § 8 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20210180829 § 8 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20210180829 § 8 a", "missing_para"⟩]
theorem ext_verified_A20210180829_0 : checkExtParaRefsTo DkLaw.D.A20210180829.law extRefs_A20210180829_0 = expectedExtFaults_A20210180829_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240116229", "6 a", 3⟩, ⟨"§ 1, stk. 2", "A20240116229", "6 a", 4⟩, ⟨"§ 1, stk. 2", "A20240116229", "6 a", 5⟩, ⟨"§ 1, stk. 2", "A20240116229", "6 a", 6⟩, ⟨"Indledning (hjemmel)", "A20240116229", "6 a", 8⟩, ⟨"Indledning (hjemmel)", "A20240116229", "6 a", 9⟩, ⟨"Indledning (hjemmel)", "A20240116229", "6 a", 10⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20240116229 § 6 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20240116229 § 6 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20240116229 § 6 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20240116229 § 6 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240116229 § 6 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240116229 § 6 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240116229 § 6 a", "missing_para"⟩]
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250032129", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250032129", "10 a", 0⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20250032129 § 10 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250032129 § 10 a", "missing_para"⟩]
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250033129", "8 d", 3⟩, ⟨"§ 1, stk. 2", "A20250033129", "8 d", 4⟩, ⟨"§ 1, stk. 2", "A20250033129", "8 d", 5⟩, ⟨"§ 1, stk. 2", "A20250033129", "8 d", 6⟩, ⟨"Indledning (hjemmel)", "A20250033129", "8 d", 10⟩, ⟨"Indledning (hjemmel)", "A20250033129", "8 d", 11⟩, ⟨"Indledning (hjemmel)", "A20250033129", "8 d", 12⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20250033129 § 8 d", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20250033129 § 8 d", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20250033129 § 8 d", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20250033129 § 8 d", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250033129 § 8 d", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250033129 § 8 d", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250033129 § 8 d", "missing_para"⟩]
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260063929", "5 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260063929", "5 d", 0⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.B20260099305
