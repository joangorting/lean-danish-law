import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240001229
import DkLaw.D.A20250105929
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A20250110429
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20210128429", "8 c", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 9, stk. 5", "A20240001229", "10", 0⟩, ⟨"§ 9, stk. 5", "A20240001229", "11", 0⟩, ⟨"§ 9, stk. 5", "A20240001229", "13", 0⟩, ⟨"§ 10, stk. 3", "A20240001229", "10", 0⟩, ⟨"§ 10, stk. 3", "A20240001229", "11", 0⟩, ⟨"§ 10, stk. 3", "A20240001229", "13", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20250105929", "29 a", 0⟩, ⟨"§ 2, stk. 3", "A20250105929", "29 b", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260084929", "34", 1⟩, ⟨"§ 6, stk. 2", "A20260084929", "4", 0⟩, ⟨"§ 6, stk. 3", "A20260084929", "4", 0⟩, ⟨"§ 7, stk. 1", "A20260084929", "2", 1⟩, ⟨"§ 10, stk. 1", "A20260084929", "4", 0⟩, ⟨"§ 10, stk. 2", "A20260084929", "4", 0⟩, ⟨"§ 11", "A20260084929", "34", 1⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 3, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 3, stk. 1", "A20260098429", "31 d", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20250110429
