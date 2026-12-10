import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260027705
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 6", "A20240100829", "3", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20250125029", "5", 0⟩, ⟨"§ 19, stk. 1", "A20250125029", "6", 0⟩, ⟨"§ 19, stk. 1", "A20250125029", "10", 0⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260089629", "159", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "70", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "73 a", 2⟩, ⟨"§ 1, stk. 2", "A20260089629", "60", 2⟩, ⟨"§ 1, stk. 2", "A20260089629", "64", 1⟩, ⟨"§ 1, stk. 2", "A20260089629", "64", 2⟩, ⟨"§ 1, stk. 2", "A20260089629", "63", 1⟩, ⟨"§ 1, stk. 2", "A20260089629", "64 b", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "71", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "66", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "67", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "68", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "69", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "162", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "121", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "122", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "127", 1⟩, ⟨"§ 1, stk. 2", "A20260089629", "131", 1⟩, ⟨"§ 1, stk. 2", "A20260089629", "133", 1⟩, ⟨"§ 1, stk. 2", "A20260089629", "135", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "138", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "140", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "140 a", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "141", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "142", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "143", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "166", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "119", 1⟩, ⟨"§ 1, stk. 2", "A20260089629", "119", 2⟩, ⟨"§ 1, stk. 2", "A20260089629", "119", 3⟩, ⟨"§ 8, stk. 1", "A20260089629", "227", 0⟩, ⟨"§ 9, stk. 2", "A20260089629", "227", 0⟩, ⟨"§ 11", "A20260089629", "135", 0⟩, ⟨"§ 12", "A20260089629", "166", 0⟩, ⟨"§ 19, stk. 2", "A20260089629", "168", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "168", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "265", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260027705
