import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240046029
import DkLaw.D.A20240100229
import DkLaw.D.A20250104629
import DkLaw.D.A20260020629
import DkLaw.D.A20260097629

namespace DkLaw.C.B20260047105
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 13", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 26, stk. 2", "A20240046029", "25 a", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240100229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240100229", "5", 0⟩, ⟨"§ 3, stk. 3", "A20240100229", "4", 2⟩, ⟨"§ 11, stk. 1", "A20240100229", "4 a", 1⟩, ⟨"§ 13", "A20240100229", "4", 2⟩, ⟨"§ 13", "A20240100229", "4 a", 1⟩, ⟨"§ 17, stk. 5", "A20240100229", "2", 0⟩, ⟨"§ 18, stk. 1", "A20240100229", "3 a", 0⟩, ⟨"§ 25, stk. 1", "A20240100229", "2", 0⟩, ⟨"§ 27, stk. 1", "A20240100229", "3 a", 0⟩, ⟨"§ 28, stk. 1", "A20240100229", "26", 1⟩, ⟨"§ 28, stk. 1", "A20240100229", "26", 2⟩, ⟨"§ 28, stk. 1", "A20240100229", "26", 3⟩, ⟨"§ 28, stk. 2", "A20240100229", "26", 1⟩, ⟨"§ 28, stk. 2", "A20240100229", "26", 2⟩, ⟨"§ 28, stk. 2", "A20240100229", "26", 3⟩, ⟨"§ 37", "A20240100229", "2", 3⟩, ⟨"§ 37", "A20240100229", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20240100229", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20240100229", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20240100229", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20240100229", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20240100229", "3 b", 4⟩, ⟨"Indledning (hjemmel)", "A20240100229", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20240100229", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20240100229", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20240100229", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20240100229", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20240100229", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20240100229", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20240100229", "14", 0⟩]
def expectedExtFaults_A20240100229_0 : List ParaFault := [⟨"§ 28, stk. 1", "A20240100229 § 26", "missing_para"⟩, ⟨"§ 28, stk. 1", "A20240100229 § 26", "missing_para"⟩, ⟨"§ 28, stk. 1", "A20240100229 § 26", "missing_para"⟩, ⟨"§ 28, stk. 2", "A20240100229 § 26", "missing_para"⟩, ⟨"§ 28, stk. 2", "A20240100229 § 26", "missing_para"⟩, ⟨"§ 28, stk. 2", "A20240100229 § 26", "missing_para"⟩]
theorem ext_verified_A20240100229_0 : checkExtParaRefsTo DkLaw.D.A20240100229.law extRefs_A20240100229_0 = expectedExtFaults_A20240100229_0 := by decide +kernel

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 2", "A20250104629", "20", 4⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260020629", "39", 0⟩, ⟨"§ 19, stk. 2", "A20260020629", "22", 2⟩, ⟨"§ 19, stk. 2", "A20260020629", "22", 4⟩, ⟨"§ 22", "A20260020629", "8 a", 4⟩, ⟨"§ 22", "A20260020629", "6", 1⟩, ⟨"§ 22", "A20260020629", "8", 1⟩, ⟨"§ 22", "A20260020629", "8", 4⟩, ⟨"§ 23, stk. 1", "A20260020629", "8 a", 4⟩, ⟨"§ 23, stk. 2", "A20260020629", "23 a", 1⟩, ⟨"§ 23, stk. 4", "A20260020629", "12", 0⟩, ⟨"§ 24, stk. 1", "A20260020629", "23 a", 1⟩, ⟨"§ 25, stk. 4", "A20260020629", "35", 1⟩, ⟨"§ 28, stk. 4", "A20260020629", "26", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260097629", "15", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20260047105
