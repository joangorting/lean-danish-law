import DkLaw.Basic
import DkLaw.D.A20200086930
import DkLaw.D.A20210068629
import DkLaw.D.A20250099529
import DkLaw.D.A20260097029
import DkLaw.D.A20260097529

namespace DkLaw.C.B20250169605
open DkLaw

def extRefs_A20200086930_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20200086930", "6", 6⟩, ⟨"§ 14, stk. 1", "A20200086930", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200086930", "5", 0⟩]
def expectedExtFaults_A20200086930_0 : List ParaFault := []
theorem ext_verified_A20200086930_0 : checkExtParaRefsTo DkLaw.D.A20200086930.law extRefs_A20200086930_0 = expectedExtFaults_A20200086930_0 := by decide +kernel

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 2", "A20210068629", "5", 1⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250099529", "55", 0⟩, ⟨"§ 1, stk. 3", "A20250099529", "57", 0⟩, ⟨"§ 1, stk. 3", "A20250099529", "40 a", 4⟩, ⟨"§ 21, stk. 1", "A20250099529", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20250099529", "40 a", 5⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260097029", "14", 1⟩, ⟨"§ 1, stk. 3", "A20260097029", "14 a", 1⟩, ⟨"§ 1, stk. 3", "A20260097029", "14 a", 4⟩, ⟨"§ 1, stk. 3", "A20260097029", "14 d", 4⟩, ⟨"§ 15, stk. 1", "A20260097029", "14", 1⟩, ⟨"§ 15, stk. 1", "A20260097029", "14 a", 1⟩, ⟨"§ 15, stk. 1", "A20260097029", "14 a", 4⟩, ⟨"§ 21, stk. 1", "A20260097029", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20260097029", "14 d", 5⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097529", "13", 11⟩, ⟨"§ 8, stk. 1", "A20260097529", "13", 4⟩, ⟨"§ 8, stk. 2", "A20260097529", "13", 5⟩, ⟨"Indledning (hjemmel)", "A20260097529", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20260097529", "13", 2⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.B20250169605
