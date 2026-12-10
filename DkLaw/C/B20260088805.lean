import DkLaw.Basic
import DkLaw.D.A20240101429
import DkLaw.D.A20250129429
import DkLaw.D.A20260095329

namespace DkLaw.C.B20260088805
open DkLaw

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 1", "A20240101429", "23 a", 1⟩, ⟨"§ 2, stk. 2", "A20240101429", "20 b", 0⟩, ⟨"§ 4, stk. 1", "A20240101429", "23 a", 1⟩, ⟨"§ 5, stk. 1", "A20240101429", "23 a", 1⟩, ⟨"§ 6", "A20240101429", "23", 0⟩, ⟨"§ 7", "A20240101429", "23 a", 3⟩, ⟨"§ 7", "A20240101429", "23 a", 4⟩, ⟨"§ 9, stk. 1", "A20240101429", "23 a", 3⟩, ⟨"§ 9, stk. 1", "A20240101429", "23 a", 4⟩, ⟨"Indledning (hjemmel)", "A20240101429", "23 a", 5⟩, ⟨"Indledning (hjemmel)", "A20240101429", "23 a", 6⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := [⟨"§ 1", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 2, stk. 2", "A20240101429 § 20 b", "missing_para"⟩, ⟨"§ 4, stk. 1", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 7", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 7", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 9, stk. 1", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 9, stk. 1", "A20240101429 § 23 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240101429 § 23 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240101429 § 23 a", "missing_para"⟩]
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 6", "A20250129429", "143", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260095329", "42 a", 5⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20260088805
