import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230093105
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "57", 6⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1", "A20260098229", "57", 1⟩, ⟨"§ 2, stk. 1", "A20260098229", "57", 2⟩, ⟨"§ 2, stk. 2", "A20260098229", "57", 2⟩, ⟨"§ 4", "A20260098229", "56", 1⟩, ⟨"§ 5, stk. 2", "A20260098229", "57", 4⟩, ⟨"§ 6, stk. 2", "A20260098229", "57", 4⟩, ⟨"§ 7, stk. 1", "A20260098229", "57", 4⟩, ⟨"§ 7, stk. 1", "A20260098229", "57", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230093105
