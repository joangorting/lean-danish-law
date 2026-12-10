import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230092505
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "55", 8⟩, ⟨"Indledning (hjemmel)", "A20230071930", "56", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1", "A20260098229", "55", 0⟩, ⟨"§ 1", "A20260098229", "56", 0⟩, ⟨"§ 3, stk. 2", "A20260098229", "55", 2⟩, ⟨"§ 3, stk. 2", "A20260098229", "55", 3⟩, ⟨"§ 3, stk. 2", "A20260098229", "55", 4⟩, ⟨"§ 4", "A20260098229", "55", 3⟩, ⟨"§ 4", "A20260098229", "55", 4⟩, ⟨"§ 5", "A20260098229", "55", 3⟩, ⟨"§ 5", "A20260098229", "55", 4⟩, ⟨"§ 5", "A20260098229", "55", 5⟩, ⟨"§ 5", "A20260098229", "55", 6⟩, ⟨"§ 5", "A20260098229", "55", 7⟩, ⟨"§ 5", "A20260098229", "112", 0⟩, ⟨"§ 6", "A20260098229", "55", 5⟩, ⟨"§ 6", "A20260098229", "55", 6⟩, ⟨"§ 7, stk. 1", "A20260098229", "56", 1⟩, ⟨"§ 7, stk. 3", "A20260098229", "56", 1⟩, ⟨"§ 8", "A20260098229", "56", 1⟩, ⟨"§ 9", "A20260098229", "56", 1⟩, ⟨"§ 10, stk. 2", "A20260098229", "56", 1⟩, ⟨"§ 11, stk. 1", "A20260098229", "55", 4⟩, ⟨"§ 11, stk. 1", "A20260098229", "55", 5⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230092505
