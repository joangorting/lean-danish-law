import DkLaw.Basic
import DkLaw.D.A20260042729
import DkLaw.D.B20190001305

namespace DkLaw.C.B20200067505
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 1", "A20260042729", "2", 1⟩, ⟨"§ 2, stk. 5", "A20260042729", "47", 1⟩, ⟨"§ 3, stk. 1", "A20260042729", "47", 1⟩, ⟨"§ 3, stk. 2", "A20260042729", "47", 1⟩, ⟨"§ 3, stk. 3", "A20260042729", "47", 1⟩, ⟨"§ 3, stk. 4", "A20260042729", "47", 1⟩, ⟨"§ 3, stk. 5", "A20260042729", "47", 1⟩, ⟨"§ 4, stk. 1", "A20260042729", "47", 1⟩, ⟨"§ 7, stk. 2", "A20260042729", "48", 1⟩, ⟨"§ 7, stk. 2", "A20260042729", "48", 2⟩, ⟨"§ 7, stk. 2", "A20260042729", "48", 3⟩, ⟨"§ 14", "A20260042729", "27", 0⟩, ⟨"§ 15", "A20260042729", "14", 3⟩, ⟨"§ 18, stk. 1", "A20260042729", "47", 1⟩, ⟨"Indledning (hjemmel)", "A20260042729", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20260042729", "47", 2⟩, ⟨"Indledning (hjemmel)", "A20260042729", "48", 5⟩, ⟨"Indledning (hjemmel)", "A20260042729", "117", 9⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

def extRefs_B20190001305_0 : List ExtParaRef := [⟨"§ 3, stk. 6", "B20190001305", "4", 5⟩, ⟨"§ 8, stk. 2", "B20190001305", "4", 2⟩, ⟨"§ 8, stk. 4", "B20190001305", "4", 3⟩, ⟨"§ 8, stk. 4", "B20190001305", "4", 4⟩, ⟨"§ 12, stk. 2", "B20190001305", "4", 2⟩, ⟨"§ 12, stk. 3", "B20190001305", "4", 0⟩, ⟨"§ 12, stk. 4", "B20190001305", "4", 3⟩, ⟨"§ 12, stk. 4", "B20190001305", "4", 4⟩, ⟨"§ 12, stk. 5", "B20190001305", "4", 0⟩]
def expectedExtFaults_B20190001305_0 : List ParaFault := []
theorem ext_verified_B20190001305_0 : checkExtParaRefsTo DkLaw.D.B20190001305.law extRefs_B20190001305_0 = expectedExtFaults_B20190001305_0 := by decide +kernel

end DkLaw.C.B20200067505
