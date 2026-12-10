import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20260098229

namespace DkLaw.C.B20240078605
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "78 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "78 d", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "78 f", 3⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230071930 § 78 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20230071930 § 78 d", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20230071930 § 78 f", "missing_para"⟩]
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 2", "A20260098229", "78 b", 4⟩, ⟨"§ 2", "A20260098229", "78 b", 1⟩, ⟨"§ 3, stk. 1", "A20260098229", "78 a", 1⟩, ⟨"§ 3, stk. 1", "A20260098229", "78 b", 1⟩, ⟨"§ 3, stk. 1", "A20260098229", "78 b", 2⟩, ⟨"§ 3, stk. 1", "A20260098229", "78 b", 3⟩, ⟨"§ 3, stk. 1", "A20260098229", "78 c", 0⟩, ⟨"§ 3, stk. 4", "A20260098229", "78 b", 3⟩, ⟨"§ 6, stk. 1", "A20260098229", "78 b", 1⟩, ⟨"§ 7", "A20260098229", "78 b", 1⟩, ⟨"§ 9", "A20260098229", "78 c", 1⟩, ⟨"§ 10, stk. 1", "A20260098229", "78 b", 4⟩, ⟨"§ 11, stk. 1", "A20260098229", "78 b", 4⟩, ⟨"§ 14", "A20260098229", "8", 4⟩, ⟨"§ 15", "A20260098229", "78 d", 1⟩, ⟨"§ 21, stk. 2", "A20260098229", "78 c", 1⟩, ⟨"§ 24", "A20260098229", "78 e", 0⟩, ⟨"§ 25, stk. 1", "A20260098229", "78 f", 2⟩, ⟨"§ 26", "A20260098229", "78 f", 1⟩, ⟨"§ 26", "A20260098229", "24", 0⟩, ⟨"§ 27, stk. 1", "A20260098229", "78 e", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20240078605
