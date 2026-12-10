import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20240172505
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1", "A20250125029", "29", 1⟩, ⟨"§ 3, stk. 2", "A20250125029", "20", 0⟩, ⟨"§ 3, stk. 2", "A20250125029", "22", 0⟩, ⟨"§ 4, stk. 1", "A20250125029", "29", 1⟩, ⟨"§ 4, stk. 1", "A20250125029", "30", 1⟩, ⟨"§ 4, stk. 2", "A20250125029", "30", 5⟩, ⟨"§ 5, stk. 1", "A20250125029", "30", 1⟩, ⟨"§ 5, stk. 1", "A20250125029", "30", 5⟩, ⟨"§ 8, stk. 3", "A20250125029", "59", 0⟩, ⟨"§ 9, stk. 1", "A20250125029", "29", 1⟩, ⟨"§ 9, stk. 1", "A20250125029", "30", 1⟩, ⟨"§ 9, stk. 2", "A20250125029", "29", 1⟩, ⟨"§ 9, stk. 2", "A20250125029", "30", 1⟩, ⟨"§ 9, stk. 3", "A20250125029", "30", 1⟩, ⟨"§ 9, stk. 4", "A20250125029", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250125029", "30", 3⟩, ⟨"Indledning (hjemmel)", "A20250125029", "30", 5⟩, ⟨"Indledning (hjemmel)", "A20250125029", "30", 6⟩, ⟨"Indledning (hjemmel)", "A20250125029", "30", 7⟩, ⟨"Indledning (hjemmel)", "A20250125029", "31", 4⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20260089629", "213", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20240172505
