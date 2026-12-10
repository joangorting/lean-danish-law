import DkLaw.Basic
import DkLaw.D.A20210006329
import DkLaw.D.A20230027129
import DkLaw.D.A20240103129
import DkLaw.D.A20250124229
import DkLaw.D.A20260040229
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429
import DkLaw.D.A20260084229

namespace DkLaw.C.A20250128629
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 35, stk. 7", "A20210006329", "15", 6⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20230027129", "2", 2⟩, ⟨"§ 10, stk. 3", "A20230027129", "2", 3⟩, ⟨"§ 13, stk. 3", "A20230027129", "2", 2⟩, ⟨"§ 13, stk. 3", "A20230027129", "2", 3⟩, ⟨"§ 14 a, stk. 2", "A20230027129", "4", 0⟩, ⟨"§ 14 a, stk. 3", "A20230027129", "4", 0⟩, ⟨"§ 28 c, stk. 3", "A20230027129", "2", 2⟩, ⟨"§ 28 c, stk. 3", "A20230027129", "2", 3⟩, ⟨"§ 30 a, stk. 1", "A20230027129", "2", 2⟩, ⟨"§ 30 a, stk. 1", "A20230027129", "2", 3⟩, ⟨"§ 30 a, stk. 2", "A20230027129", "2", 2⟩, ⟨"§ 30 a, stk. 2", "A20230027129", "2", 3⟩, ⟨"§ 40, stk. 3", "A20230027129", "2", 2⟩, ⟨"§ 40, stk. 3", "A20230027129", "2", 3⟩, ⟨"§ 56, stk. 2", "A20230027129", "2", 2⟩, ⟨"§ 56, stk. 2", "A20230027129", "2", 3⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 35 d, stk. 3", "A20240103129", "43 b", 0⟩, ⟨"§ 35 d, stk. 3", "A20240103129", "43 c", 0⟩, ⟨"§ 35 d, stk. 3", "A20240103129", "43 d", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20250124229_0 : List ExtParaRef := [⟨"§ 35, stk. 11", "A20250124229", "2", 0⟩]
def expectedExtFaults_A20250124229_0 : List ParaFault := []
theorem ext_verified_A20250124229_0 : checkExtParaRefsTo DkLaw.D.A20250124229.law extRefs_A20250124229_0 = expectedExtFaults_A20250124229_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 47, stk. 1", "A20260040229", "7", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 35, stk. 11", "A20260046529", "23", 0⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20260054429", "5", 0⟩, ⟨"§ 14, stk. 4", "A20260054429", "5", 0⟩, ⟨"§ 35, stk. 11", "A20260054429", "37", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 35 g, stk. 7", "A20260084229", "33", 0⟩, ⟨"§ 35 h, stk. 5", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20250128629
