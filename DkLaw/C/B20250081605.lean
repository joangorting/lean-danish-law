import DkLaw.Basic
import DkLaw.D.A20190133429
import DkLaw.D.A20250129829

namespace DkLaw.C.B20250081605
open DkLaw

def extRefs_A20190133429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190133429", "3 d", 4⟩, ⟨"§ 1, stk. 3", "A20190133429", "3 d", 2⟩, ⟨"§ 1, stk. 4", "A20190133429", "3 d", 2⟩, ⟨"§ 1, stk. 5", "A20190133429", "3 d", 2⟩, ⟨"§ 2, stk. 1", "A20190133429", "3 d", 2⟩, ⟨"§ 4, stk. 1", "A20190133429", "3 d", 2⟩, ⟨"§ 5, stk. 2", "A20190133429", "3 d", 2⟩, ⟨"§ 6", "A20190133429", "3 d", 2⟩, ⟨"§ 7, stk. 1", "A20190133429", "3 d", 2⟩, ⟨"Indledning (hjemmel)", "A20190133429", "3 d", 6⟩]
def expectedExtFaults_A20190133429_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20190133429 § 3 d", "missing_para"⟩, ⟨"§ 1, stk. 3", "A20190133429 § 3 d", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20190133429 § 3 d", "missing_para"⟩, ⟨"§ 1, stk. 5", "A20190133429 § 3 d", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20190133429 § 3 d", "missing_para"⟩, ⟨"§ 4, stk. 1", "A20190133429 § 3 d", "missing_para"⟩, ⟨"§ 5, stk. 2", "A20190133429 § 3 d", "missing_para"⟩, ⟨"§ 6", "A20190133429 § 3 d", "missing_para"⟩, ⟨"§ 7, stk. 1", "A20190133429 § 3 d", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20190133429 § 3 d", "missing_para"⟩]
theorem ext_verified_A20190133429_0 : checkExtParaRefsTo DkLaw.D.A20190133429.law extRefs_A20190133429_0 = expectedExtFaults_A20190133429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250129829", "109", 1⟩, ⟨"§ 8, stk. 2", "A20250129829", "109", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20250081605
