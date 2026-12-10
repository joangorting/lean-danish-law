import DkLaw.Basic
import DkLaw.D.A20190079129
import DkLaw.D.A20260064129

namespace DkLaw.C.B20260082005
open DkLaw

def extRefs_A20190079129_0 : List ExtParaRef := [⟨"§ 2", "A20190079129", "3", 2⟩, ⟨"§ 3, stk. 1", "A20190079129", "1", 0⟩, ⟨"§ 6", "A20190079129", "3", 1⟩, ⟨"§ 6", "A20190079129", "3", 2⟩, ⟨"§ 6", "A20190079129", "3", 3⟩, ⟨"§ 7, stk. 1", "A20190079129", "4", 1⟩, ⟨"§ 8", "A20190079129", "3", 1⟩, ⟨"§ 8", "A20190079129", "3", 2⟩, ⟨"§ 8", "A20190079129", "3", 3⟩, ⟨"§ 10, stk. 1", "A20190079129", "4", 3⟩, ⟨"§ 10, stk. 8", "A20190079129", "3", 0⟩, ⟨"§ 12, stk. 1", "A20190079129", "4 a", 0⟩, ⟨"§ 15, stk. 1", "A20190079129", "4 a", 0⟩, ⟨"§ 18, stk. 1", "A20190079129", "4 b", 0⟩, ⟨"Indledning (hjemmel)", "A20190079129", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20190079129", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20190079129", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20190079129", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20190079129", "4", 6⟩, ⟨"Indledning (hjemmel)", "A20190079129", "4", 7⟩, ⟨"Indledning (hjemmel)", "A20190079129", "4 a", 3⟩, ⟨"Indledning (hjemmel)", "A20190079129", "4 b", 2⟩, ⟨"Indledning (hjemmel)", "A20190079129", "4 c", 2⟩, ⟨"Indledning (hjemmel)", "A20190079129", "4 c", 4⟩, ⟨"Indledning (hjemmel)", "A20190079129", "5", 0⟩]
def expectedExtFaults_A20190079129_0 : List ParaFault := []
theorem ext_verified_A20190079129_0 : checkExtParaRefsTo DkLaw.D.A20190079129.law extRefs_A20190079129_0 = expectedExtFaults_A20190079129_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260064129", "114", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20260082005
