import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20240020929
import DkLaw.D.A20250150029

namespace DkLaw.C.B20150011105
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 5", "A20240001229", "6", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240020929", "45", 0⟩, ⟨"§ 3, stk. 2", "A20240020929", "45", 0⟩, ⟨"§ 5", "A20240020929", "74", 0⟩, ⟨"§ 5", "A20240020929", "76", 0⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "8 a", 0⟩, ⟨"§ 1, stk. 1", "A20250150029", "12", 3⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20150011105
