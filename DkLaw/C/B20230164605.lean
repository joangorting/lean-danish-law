import DkLaw.Basic
import DkLaw.D.A20260053529
import DkLaw.D.A20260087029
import DkLaw.D.B20140069305

namespace DkLaw.C.B20230164605
open DkLaw

def extRefs_A20260053529_0 : List ExtParaRef := [⟨"§ 24, stk. 4", "A20260053529", "13", 2⟩, ⟨"§ 25", "A20260053529", "17", 0⟩, ⟨"§ 27", "A20260053529", "8", 0⟩, ⟨"§ 27", "A20260053529", "10", 0⟩, ⟨"§ 27", "A20260053529", "11", 0⟩, ⟨"§ 27", "A20260053529", "13", 0⟩, ⟨"§ 28", "A20260053529", "12", 2⟩]
def expectedExtFaults_A20260053529_0 : List ParaFault := []
theorem ext_verified_A20260053529_0 : checkExtParaRefsTo DkLaw.D.A20260053529.law extRefs_A20260053529_0 = expectedExtFaults_A20260053529_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260087029", "28", 0⟩, ⟨"§ 3, stk. 2", "A20260087029", "30 b", 0⟩, ⟨"§ 4, stk. 1", "A20260087029", "5", 1⟩, ⟨"§ 4, stk. 1", "A20260087029", "5", 2⟩, ⟨"§ 4, stk. 1", "A20260087029", "5", 3⟩, ⟨"§ 4, stk. 1", "A20260087029", "5", 4⟩, ⟨"§ 4, stk. 1", "A20260087029", "7", 0⟩, ⟨"§ 4, stk. 1", "A20260087029", "7 a", 0⟩, ⟨"§ 4, stk. 1", "A20260087029", "9", 0⟩, ⟨"§ 4, stk. 1", "A20260087029", "11", 0⟩, ⟨"§ 4, stk. 1", "A20260087029", "14 b", 1⟩, ⟨"§ 4, stk. 1", "A20260087029", "14 b", 2⟩, ⟨"§ 4, stk. 1", "A20260087029", "19 c", 2⟩, ⟨"§ 4, stk. 1", "A20260087029", "19 d", 2⟩, ⟨"§ 4, stk. 1", "A20260087029", "19 d", 4⟩, ⟨"§ 6, stk. 1", "A20260087029", "52 a", 0⟩, ⟨"§ 7, stk. 2", "A20260087029", "45", 2⟩, ⟨"§ 14, stk. 1", "A20260087029", "22", 5⟩, ⟨"§ 21, stk. 1", "A20260087029", "22 b", 0⟩, ⟨"§ 25", "A20260087029", "56", 0⟩, ⟨"§ 26, stk. 1", "A20260087029", "22 b", 0⟩, ⟨"§ 33, stk. 2", "A20260087029", "22 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20260087029", "19 i", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "20", 7⟩, ⟨"Indledning (hjemmel)", "A20260087029", "20", 8⟩, ⟨"Indledning (hjemmel)", "A20260087029", "22 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260087029", "30 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260087029", "51 b", 3⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_B20140069305_0 : List ExtParaRef := [⟨"§ 15", "B20140069305", "12", 2⟩, ⟨"§ 19", "B20140069305", "8", 0⟩]
def expectedExtFaults_B20140069305_0 : List ParaFault := []
theorem ext_verified_B20140069305_0 : checkExtParaRefsTo DkLaw.D.B20140069305.law extRefs_B20140069305_0 = expectedExtFaults_B20140069305_0 := by decide +kernel

end DkLaw.C.B20230164605
