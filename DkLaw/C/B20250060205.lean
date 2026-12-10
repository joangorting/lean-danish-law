import DkLaw.Basic
import DkLaw.D.A20130120929
import DkLaw.D.A20240005329
import DkLaw.D.A20240011629
import DkLaw.D.A20260028529

namespace DkLaw.C.B20250060205
open DkLaw

def extRefs_A20130120929_0 : List ExtParaRef := [⟨"§ 47, stk. 1", "A20130120929", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20130120929", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20130120929", "4", 2⟩]
def expectedExtFaults_A20130120929_0 : List ParaFault := []
theorem ext_verified_A20130120929_0 : checkExtParaRefsTo DkLaw.D.A20130120929.law extRefs_A20130120929_0 = expectedExtFaults_A20130120929_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20240005329", "46", 1⟩, ⟨"§ 18, stk. 1", "A20240005329", "46", 1⟩, ⟨"§ 18, stk. 2", "A20240005329", "46", 2⟩, ⟨"Indledning (hjemmel)", "A20240005329", "25", 4⟩, ⟨"Indledning (hjemmel)", "A20240005329", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240005329", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20240005329", "34", 3⟩, ⟨"Indledning (hjemmel)", "A20240005329", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20240005329", "47", 1⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20240011629", "1", 0⟩, ⟨"§ 12, stk. 3", "A20240011629", "2", 2⟩, ⟨"§ 14, stk. 2", "A20240011629", "1", 0⟩, ⟨"§ 14, stk. 2", "A20240011629", "2", 2⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 11", "A20260028529", "21", 0⟩, ⟨"§ 12, stk. 1", "A20260028529", "21", 0⟩, ⟨"§ 13", "A20260028529", "21", 0⟩, ⟨"§ 16", "A20260028529", "21", 0⟩, ⟨"§ 21, stk. 1", "A20260028529", "21", 0⟩, ⟨"§ 22, stk. 2", "A20260028529", "21", 0⟩, ⟨"§ 44, stk. 2", "A20260028529", "19", 1⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B20250060205
