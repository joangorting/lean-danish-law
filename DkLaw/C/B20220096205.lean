import DkLaw.Basic
import DkLaw.D.A20220087030

namespace DkLaw.C.B20220096205
open DkLaw

def extRefs_A20220087030_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20220087030", "11", 0⟩, ⟨"§ 2, stk. 2", "A20220087030", "3", 2⟩, ⟨"§ 5, stk. 1", "A20220087030", "3", 2⟩, ⟨"§ 6", "A20220087030", "2", 2⟩, ⟨"§ 8, stk. 1", "A20220087030", "9", 0⟩, ⟨"§ 12, stk. 1", "A20220087030", "14", 1⟩, ⟨"§ 12, stk. 2", "A20220087030", "14", 6⟩, ⟨"§ 12, stk. 3", "A20220087030", "14", 0⟩, ⟨"§ 13, stk. 4", "A20220087030", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20220087030", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20220087030", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20220087030", "10", 4⟩, ⟨"Indledning (hjemmel)", "A20220087030", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20220087030", "12", 5⟩, ⟨"Indledning (hjemmel)", "A20220087030", "13", 5⟩, ⟨"Indledning (hjemmel)", "A20220087030", "14", 9⟩, ⟨"Indledning (hjemmel)", "A20220087030", "16", 2⟩]
def expectedExtFaults_A20220087030_0 : List ParaFault := []
theorem ext_verified_A20220087030_0 : checkExtParaRefsTo DkLaw.D.A20220087030.law extRefs_A20220087030_0 = expectedExtFaults_A20220087030_0 := by decide +kernel

end DkLaw.C.B20220096205
