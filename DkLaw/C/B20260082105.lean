import DkLaw.Basic
import DkLaw.D.A20260037929
import DkLaw.D.A20260064129

namespace DkLaw.C.B20260082105
open DkLaw

def extRefs_A20260037929_0 : List ExtParaRef := [⟨"§ 1", "A20260037929", "2", 1⟩, ⟨"§ 3", "A20260037929", "4", 1⟩, ⟨"§ 4, stk. 1", "A20260037929", "2", 0⟩, ⟨"§ 7", "A20260037929", "7", 2⟩, ⟨"§ 8, stk. 1", "A20260037929", "11", 1⟩, ⟨"§ 8, stk. 4", "A20260037929", "5", 0⟩, ⟨"§ 9, stk. 1", "A20260037929", "11", 1⟩, ⟨"§ 10", "A20260037929", "7", 1⟩, ⟨"§ 12, stk. 1", "A20260037929", "11", 1⟩, ⟨"§ 12, stk. 1", "A20260037929", "11", 3⟩, ⟨"§ 12, stk. 8", "A20260037929", "6", 0⟩, ⟨"§ 12, stk. 8", "A20260037929", "7", 0⟩, ⟨"§ 14, stk. 1", "A20260037929", "9", 3⟩, ⟨"§ 17, stk. 1", "A20260037929", "9", 0⟩, ⟨"§ 18, stk. 1", "A20260037929", "9", 3⟩, ⟨"§ 18, stk. 1", "A20260037929", "9", 4⟩, ⟨"§ 20, stk. 1", "A20260037929", "9 b", 0⟩, ⟨"§ 24, stk. 1", "A20260037929", "9 a", 0⟩, ⟨"§ 24, stk. 2", "A20260037929", "9 a", 0⟩, ⟨"§ 24, stk. 2", "A20260037929", "3", 1⟩, ⟨"§ 24, stk. 2", "A20260037929", "3", 2⟩, ⟨"§ 24, stk. 2", "A20260037929", "3", 3⟩, ⟨"§ 24, stk. 2", "A20260037929", "4", 0⟩, ⟨"§ 25, stk. 1", "A20260037929", "9 a", 0⟩, ⟨"§ 25, stk. 1", "A20260037929", "7", 0⟩, ⟨"§ 25, stk. 2", "A20260037929", "9 a", 0⟩, ⟨"§ 25, stk. 6", "A20260037929", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260037929", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20260037929", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20260037929", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20260037929", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20260037929", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20260037929", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260037929", "9", 6⟩, ⟨"Indledning (hjemmel)", "A20260037929", "9 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260037929", "9 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260037929", "9 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260037929", "9 c", 4⟩, ⟨"Indledning (hjemmel)", "A20260037929", "11", 6⟩, ⟨"Indledning (hjemmel)", "A20260037929", "11", 7⟩, ⟨"Indledning (hjemmel)", "A20260037929", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20260037929", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20260037929", "14", 0⟩]
def expectedExtFaults_A20260037929_0 : List ParaFault := []
theorem ext_verified_A20260037929_0 : checkExtParaRefsTo DkLaw.D.A20260037929.law extRefs_A20260037929_0 = expectedExtFaults_A20260037929_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260064129", "114", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20260082105
