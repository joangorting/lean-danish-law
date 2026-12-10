import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20240014729
import DkLaw.D.A20240123029
import DkLaw.D.A20250024529

namespace DkLaw.C.B20200051605
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 2", "A20240011629", "2", 2⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1", "A20240014729", "26", 0⟩, ⟨"§ 2", "A20240014729", "26", 1⟩, ⟨"§ 4, stk. 5", "A20240014729", "26", 1⟩, ⟨"§ 8, stk. 3", "A20240014729", "26", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 2", "A20240123029", "20 b", 0⟩, ⟨"§ 2", "A20240123029", "20 c", 0⟩, ⟨"§ 4, stk. 2", "A20240123029", "20 b", 1⟩, ⟨"§ 7, stk. 3", "A20240123029", "20 b", 1⟩, ⟨"§ 8, stk. 3", "A20240123029", "20 b", 0⟩, ⟨"§ 16, stk. 1", "A20240123029", "20 b", 0⟩, ⟨"§ 17, stk. 1", "A20240123029", "20 b", 1⟩, ⟨"§ 17, stk. 2", "A20240123029", "20 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240123029", "20 b", 6⟩, ⟨"Indledning (hjemmel)", "A20240123029", "26 b", 9⟩, ⟨"Indledning (hjemmel)", "A20240123029", "26 b", 10⟩, ⟨"Indledning (hjemmel)", "A20240123029", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240123029", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20240123029", "36 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240123029", "36 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240123029", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20240123029", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20240123029", "44", 3⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 1", "A20250024529", "16 b", 1⟩, ⟨"§ 2", "A20250024529", "16 b", 1⟩, ⟨"§ 2", "A20250024529", "16 a", 1⟩, ⟨"§ 4, stk. 1", "A20250024529", "16 b", 1⟩, ⟨"§ 4, stk. 2", "A20250024529", "16 b", 1⟩, ⟨"§ 4, stk. 3", "A20250024529", "16 b", 1⟩, ⟨"§ 4, stk. 3", "A20250024529", "3", 1⟩, ⟨"§ 4, stk. 3", "A20250024529", "16 a", 1⟩, ⟨"§ 7, stk. 2", "A20250024529", "16 b", 1⟩, ⟨"§ 8, stk. 1", "A20250024529", "16 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250024529", "16 b", 5⟩, ⟨"Indledning (hjemmel)", "A20250024529", "16 b", 6⟩, ⟨"Indledning (hjemmel)", "A20250024529", "18 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250024529", "18 c", 2⟩, ⟨"Indledning (hjemmel)", "A20250024529", "20", 3⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.B20200051605
