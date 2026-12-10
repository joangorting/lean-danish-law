import DkLaw.Basic
import DkLaw.D.A20210143630
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529
import DkLaw.D.A20260046829

namespace DkLaw.C.A20250143929
open DkLaw

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20210143630", "2", 0⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260043229", "10", 0⟩, ⟨"§ 2", "A20260043229", "5", 1⟩, ⟨"§ 3, stk. 2", "A20260043229", "5", 3⟩, ⟨"§ 5, stk. 1", "A20260043229", "5", 3⟩, ⟨"§ 15, stk. 2", "A20260043229", "5", 3⟩, ⟨"§ 19, stk. 1", "A20260043229", "5", 3⟩, ⟨"§ 25, stk. 2", "A20260043229", "345", 0⟩, ⟨"§ 31, stk. 1", "A20260043229", "354 a", 0⟩, ⟨"§ 33", "A20260043229", "345", 12⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 6⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 7⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 8⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 9⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 10⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 11⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 12⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 13⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 14⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 15⟩, ⟨"§ 35, stk. 2", "A20260043229", "354", 16⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260044529", "9", 0⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260046829", "5", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.A20250143929
