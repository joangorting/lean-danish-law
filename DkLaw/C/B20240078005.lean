import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20260098229

namespace DkLaw.C.B20240078005
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "76", 4⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "76", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "76", 2⟩, ⟨"§ 1, stk. 3", "A20260098229", "76", 1⟩, ⟨"§ 6", "A20260098229", "76", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20240078005
