import DkLaw.Basic
import DkLaw.D.A20240101429
import DkLaw.D.A20260095329
import DkLaw.D.A20260098229

namespace DkLaw.C.B20260088905
open DkLaw

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 1", "A20240101429", "23 a", 5⟩, ⟨"§ 2", "A20240101429", "13", 1⟩, ⟨"§ 2", "A20240101429", "13", 2⟩, ⟨"§ 5", "A20240101429", "23 a", 5⟩, ⟨"§ 6, stk. 1", "A20240101429", "23 a", 5⟩, ⟨"§ 6, stk. 2", "A20240101429", "23 a", 5⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := [⟨"§ 1", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 5", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 6, stk. 1", "A20240101429 § 23 a", "missing_para"⟩, ⟨"§ 6, stk. 2", "A20240101429 § 23 a", "missing_para"⟩]
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 14", "A20260095329", "42 a", 1⟩, ⟨"§ 14", "A20260095329", "42 a", 2⟩, ⟨"§ 14", "A20260095329", "42 b", 1⟩, ⟨"§ 14", "A20260095329", "42 b", 3⟩, ⟨"§ 14", "A20260095329", "42 b", 8⟩, ⟨"§ 14", "A20260095329", "42 b", 9⟩, ⟨"§ 15", "A20260095329", "42 a", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 7", "A20260098229", "78 h", 1⟩, ⟨"§ 8", "A20260098229", "78 h", 2⟩, ⟨"§ 11", "A20260098229", "78 i", 1⟩, ⟨"§ 11", "A20260098229", "78 i", 2⟩, ⟨"§ 17, stk. 1", "A20260098229", "78 j", 1⟩, ⟨"§ 17, stk. 1", "A20260098229", "78 i", 1⟩, ⟨"§ 17, stk. 1", "A20260098229", "78 i", 2⟩, ⟨"§ 24, stk. 1", "A20260098229", "78 k", 0⟩, ⟨"§ 24, stk. 2", "A20260098229", "78 i", 1⟩, ⟨"§ 24, stk. 2", "A20260098229", "78 i", 2⟩, ⟨"§ 25, stk. 1", "A20260098229", "78 k", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "78 g", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "78 i", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "78 j", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "78 j", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "78 l", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20260088905
