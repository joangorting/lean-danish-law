import DkLaw.Basic
import DkLaw.D.A20250032129
import DkLaw.D.A20250033129
import DkLaw.D.A20260040229
import DkLaw.D.A20260063929

namespace DkLaw.C.B20260032805
open DkLaw

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20250032129", "75 a", 0⟩, ⟨"§ 1, stk. 6", "A20250032129", "75 a", 0⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20250033129", "149 a", 1⟩, ⟨"§ 1, stk. 6", "A20250033129", "149 a", 2⟩, ⟨"§ 1, stk. 6", "A20250033129", "149 a", 3⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260040229", "7", 2⟩, ⟨"§ 1, stk. 1", "A20260040229", "7", 1⟩, ⟨"§ 1, stk. 1", "A20260040229", "99", 2⟩, ⟨"§ 1, stk. 1", "A20260040229", "99 a", 0⟩, ⟨"§ 1, stk. 3", "A20260040229", "99 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260040229", "99 a", 14⟩, ⟨"Indledning (hjemmel)", "A20260040229", "99 a", 15⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20260063929", "11", 1⟩, ⟨"§ 1, stk. 6", "A20260063929", "11", 2⟩, ⟨"§ 1, stk. 6", "A20260063929", "19", 0⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.B20260032805
