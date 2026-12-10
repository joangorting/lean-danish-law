import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230090405
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "78", 5⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "78", 1⟩, ⟨"§ 1, stk. 2", "A20260098229", "78", 2⟩, ⟨"§ 2, stk. 1", "A20260098229", "78", 1⟩, ⟨"§ 2, stk. 1", "A20260098229", "78", 2⟩, ⟨"§ 8, stk. 1", "A20260098229", "78", 3⟩, ⟨"§ 10, stk. 4", "A20260098229", "78", 4⟩, ⟨"§ 11, stk. 1", "A20260098229", "78", 4⟩, ⟨"§ 11, stk. 2", "A20260098229", "21", 0⟩, ⟨"§ 11, stk. 2", "A20260098229", "24", 0⟩, ⟨"§ 13, stk. 1", "A20260098229", "78", 1⟩, ⟨"§ 13, stk. 1", "A20260098229", "78", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "78", 5⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230090405
