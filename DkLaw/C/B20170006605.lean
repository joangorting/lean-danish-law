import DkLaw.Basic
import DkLaw.D.A20060022529
import DkLaw.D.A20070019829

namespace DkLaw.C.B20170006605
open DkLaw

def extRefs_A20060022529_0 : List ExtParaRef := [⟨"§ 6", "A20060022529", "13", 4⟩, ⟨"§ 9", "A20060022529", "1", 3⟩, ⟨"§ 9", "A20060022529", "6", 0⟩, ⟨"§ 11", "A20060022529", "4", 0⟩, ⟨"§ 12, stk. 2", "A20060022529", "14", 1⟩, ⟨"§ 14, stk. 2", "A20060022529", "15", 2⟩, ⟨"§ 14, stk. 2", "A20060022529", "15", 3⟩, ⟨"§ 18, stk. 1", "A20060022529", "19", 0⟩, ⟨"§ 18, stk. 3", "A20060022529", "27", 0⟩, ⟨"§ 20, stk. 1", "A20060022529", "4", 0⟩, ⟨"§ 20, stk. 3", "A20060022529", "4", 0⟩, ⟨"§ 25, stk. 1", "A20060022529", "27", 0⟩, ⟨"§ 25, stk. 1", "A20060022529", "28", 0⟩, ⟨"§ 26", "A20060022529", "30 a", 0⟩, ⟨"§ 34, stk. 6", "A20060022529", "9", 1⟩, ⟨"§ 35", "A20060022529", "36", 2⟩, ⟨"Indledning (hjemmel)", "A20060022529", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20060022529", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20060022529", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20060022529", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20060022529", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20060022529", "13", 5⟩, ⟨"Indledning (hjemmel)", "A20060022529", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20060022529", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20060022529", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20060022529", "25", 1⟩, ⟨"Indledning (hjemmel)", "A20060022529", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20060022529", "36", 2⟩]
def expectedExtFaults_A20060022529_0 : List ParaFault := []
theorem ext_verified_A20060022529_0 : checkExtParaRefsTo DkLaw.D.A20060022529.law extRefs_A20060022529_0 = expectedExtFaults_A20060022529_0 := by decide +kernel

def extRefs_A20070019829_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20070019829", "6", 0⟩, ⟨"§ 29", "A20070019829", "6", 0⟩]
def expectedExtFaults_A20070019829_0 : List ParaFault := []
theorem ext_verified_A20070019829_0 : checkExtParaRefsTo DkLaw.D.A20070019829.law extRefs_A20070019829_0 = expectedExtFaults_A20070019829_0 := by decide +kernel

end DkLaw.C.B20170006605
