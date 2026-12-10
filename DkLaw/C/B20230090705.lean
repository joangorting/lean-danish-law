import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230090705
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "75", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250129429", "58", 1⟩, ⟨"§ 5, stk. 1", "A20250129429", "86", 0⟩, ⟨"§ 5, stk. 2", "A20250129429", "86", 1⟩, ⟨"§ 12, stk. 4", "A20250129429", "58", 1⟩, ⟨"§ 19, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 19, stk. 2", "A20250129429", "70", 0⟩, ⟨"§ 19, stk. 2", "A20250129429", "89 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20250129829", "1025", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "79 a", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "79 a", 2⟩, ⟨"§ 1, stk. 1", "A20260098229", "79 d", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "79 e", 1⟩, ⟨"§ 3", "A20260098229", "16", 0⟩, ⟨"§ 4, stk. 2", "A20260098229", "15", 0⟩, ⟨"§ 4, stk. 2", "A20260098229", "16", 0⟩, ⟨"§ 4, stk. 2", "A20260098229", "112", 0⟩, ⟨"§ 5, stk. 3", "A20260098229", "14", 2⟩, ⟨"§ 6, stk. 1", "A20260098229", "18", 2⟩, ⟨"§ 7, stk. 1", "A20260098229", "18", 3⟩, ⟨"§ 7, stk. 5", "A20260098229", "106", 0⟩, ⟨"§ 7, stk. 5", "A20260098229", "1", 2⟩, ⟨"§ 8, stk. 1", "A20260098229", "17", 0⟩, ⟨"§ 8, stk. 2", "A20260098229", "16", 0⟩, ⟨"§ 8, stk. 2", "A20260098229", "17", 0⟩, ⟨"§ 10, stk. 1", "A20260098229", "14", 2⟩, ⟨"§ 10, stk. 1", "A20260098229", "14", 3⟩, ⟨"§ 12, stk. 1", "A20260098229", "79 a", 1⟩, ⟨"§ 12, stk. 2", "A20260098229", "79 a", 0⟩, ⟨"§ 13, stk. 1", "A20260098229", "79 a", 2⟩, ⟨"§ 14, stk. 1", "A20260098229", "79 d", 1⟩, ⟨"§ 15, stk. 1", "A20260098229", "79 e", 1⟩, ⟨"§ 17, stk. 1", "A20260098229", "75", 0⟩, ⟨"§ 17, stk. 1", "A20260098229", "76", 0⟩, ⟨"§ 18, stk. 2", "A20260098229", "79 a", 1⟩, ⟨"§ 18, stk. 2", "A20260098229", "79 a", 2⟩, ⟨"§ 18, stk. 2", "A20260098229", "79 d", 1⟩, ⟨"§ 18, stk. 2", "A20260098229", "79 e", 1⟩, ⟨"§ 21, stk. 3", "A20260098229", "79 a", 1⟩, ⟨"§ 21, stk. 3", "A20260098229", "79 a", 2⟩, ⟨"§ 21, stk. 3", "A20260098229", "79 d", 1⟩, ⟨"§ 21, stk. 4", "A20260098229", "79 a", 1⟩, ⟨"§ 21, stk. 5", "A20260098229", "79 a", 2⟩, ⟨"§ 21, stk. 5", "A20260098229", "79 d", 1⟩, ⟨"§ 24, stk. 1", "A20260098229", "14", 0⟩, ⟨"§ 24, stk. 1", "A20260098229", "16", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20260098229 § 79 d", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20260098229 § 79 e", "missing_para"⟩, ⟨"§ 7, stk. 5", "A20260098229 § 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 12, stk. 1", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 12, stk. 2", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 13, stk. 1", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 14, stk. 1", "A20260098229 § 79 d", "missing_para"⟩, ⟨"§ 15, stk. 1", "A20260098229 § 79 e", "missing_para"⟩, ⟨"§ 18, stk. 2", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 18, stk. 2", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 18, stk. 2", "A20260098229 § 79 d", "missing_para"⟩, ⟨"§ 18, stk. 2", "A20260098229 § 79 e", "missing_para"⟩, ⟨"§ 21, stk. 3", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 21, stk. 3", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 21, stk. 3", "A20260098229 § 79 d", "missing_para"⟩, ⟨"§ 21, stk. 4", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 21, stk. 5", "A20260098229 § 79 a", "missing_para"⟩, ⟨"§ 21, stk. 5", "A20260098229 § 79 d", "missing_para"⟩]
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230090705
