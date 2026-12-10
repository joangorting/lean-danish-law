import DkLaw.Basic
import DkLaw.D.A20250105929
import DkLaw.D.A20250150029

namespace DkLaw.C.B20180165605
open DkLaw

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20250105929", "26", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1", "A20250150029", "8 a", 2⟩, ⟨"§ 4, stk. 1", "A20250150029", "12", 3⟩, ⟨"§ 5, stk. 1", "A20250150029", "8 a", 2⟩, ⟨"§ 5, stk. 1", "A20250150029", "12", 3⟩, ⟨"§ 5, stk. 2", "A20250150029", "8 a", 2⟩, ⟨"§ 5, stk. 2", "A20250150029", "12", 3⟩, ⟨"§ 5, stk. 3", "A20250150029", "8 a", 2⟩, ⟨"§ 5, stk. 3", "A20250150029", "12", 3⟩, ⟨"§ 6", "A20250150029", "8 a", 2⟩, ⟨"§ 6", "A20250150029", "12", 3⟩, ⟨"§ 7, stk. 1", "A20250150029", "8 a", 2⟩, ⟨"§ 7, stk. 1", "A20250150029", "12", 3⟩, ⟨"§ 7, stk. 3", "A20250150029", "8 a", 2⟩, ⟨"§ 7, stk. 3", "A20250150029", "12", 3⟩, ⟨"§ 8, stk. 2", "A20250150029", "8 a", 2⟩, ⟨"§ 8, stk. 2", "A20250150029", "12", 3⟩, ⟨"§ 8, stk. 2", "A20250150029", "8 a", 1⟩, ⟨"§ 8, stk. 2", "A20250150029", "12", 2⟩, ⟨"§ 8, stk. 3", "A20250150029", "8 a", 1⟩, ⟨"§ 8, stk. 3", "A20250150029", "12", 2⟩, ⟨"§ 9, stk. 2", "A20250150029", "8 a", 0⟩, ⟨"§ 9, stk. 2", "A20250150029", "12", 3⟩, ⟨"§ 9, stk. 3", "A20250150029", "8 a", 0⟩, ⟨"§ 9, stk. 3", "A20250150029", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20250150029", "8 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250150029", "12", 4⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20180165605
