import DkLaw.Basic
import DkLaw.D.A20210006329
import DkLaw.D.A20230027129
import DkLaw.D.A20230038629
import DkLaw.D.A20240043529
import DkLaw.D.A20240103129
import DkLaw.D.A20250026529
import DkLaw.D.A20250124229
import DkLaw.D.A20250128629
import DkLaw.D.A20260040229
import DkLaw.D.A20260042829
import DkLaw.D.A20260046529

namespace DkLaw.C.A20260054429
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 37, stk. 10", "A20210006329", "15", 1⟩, ⟨"§ 37, stk. 10", "A20210006329", "15", 2⟩, ⟨"§ 37, stk. 10", "A20210006329", "15", 4⟩, ⟨"§ 37, stk. 10", "A20210006329", "15", 5⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 5", "A20230027129", "2", 2⟩, ⟨"§ 5", "A20230027129", "2", 3⟩, ⟨"§ 21, stk. 1", "A20230027129", "2", 2⟩, ⟨"§ 21, stk. 1", "A20230027129", "2", 3⟩, ⟨"§ 22 a, stk. 3", "A20230027129", "4 a", 0⟩, ⟨"§ 76, stk. 2", "A20230027129", "2", 2⟩, ⟨"§ 76, stk. 2", "A20230027129", "2", 3⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 34 a, stk. 1", "A20230038629", "17", 0⟩, ⟨"§ 34 a, stk. 1", "A20230038629", "19", 0⟩, ⟨"§ 34 b, stk. 1", "A20230038629", "20", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 33, stk. 4", "A20240043529", "103", 0⟩, ⟨"§ 34, stk. 5", "A20240043529", "103", 0⟩, ⟨"§ 34 a, stk. 2", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 6 e, stk. 1", "A20240103129", "30", 0⟩, ⟨"§ 22 b, stk. 2", "A20240103129", "28", 0⟩, ⟨"§ 27 c, stk. 4", "A20240103129", "39", 0⟩, ⟨"§ 27 c, stk. 4", "A20240103129", "41", 0⟩, ⟨"§ 27 c, stk. 4", "A20240103129", "43 f", 1⟩, ⟨"§ 27 c, stk. 4", "A20240103129", "43 g", 1⟩, ⟨"§ 27 c, stk. 4", "A20240103129", "44", 2⟩, ⟨"§ 27 c, stk. 4", "A20240103129", "47", 0⟩, ⟨"§ 27 c, stk. 6", "A20240103129", "35", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := [⟨"§ 27 c, stk. 4", "A20240103129 § 44", "repealed_para"⟩]
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 20 b, stk. 3", "A20250026529", "2", 1⟩, ⟨"§ 37 a, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 37 a, stk. 2", "A20250026529", "2", 5⟩, ⟨"§ 37 a, stk. 3", "A20250026529", "2", 1⟩, ⟨"§ 37 a, stk. 3", "A20250026529", "2", 5⟩, ⟨"§ 37 a, stk. 4", "A20250026529", "2", 1⟩, ⟨"§ 37 a, stk. 4", "A20250026529", "2", 5⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124229_0 : List ExtParaRef := [⟨"§ 37, stk. 2", "A20250124229", "2", 1⟩, ⟨"§ 37, stk. 2", "A20250124229", "2", 2⟩, ⟨"§ 37, stk. 2", "A20250124229", "2", 3⟩, ⟨"§ 37, stk. 8", "A20250124229", "6", 0⟩]
def expectedExtFaults_A20250124229_0 : List ParaFault := []
theorem ext_verified_A20250124229_0 : checkExtParaRefsTo DkLaw.D.A20250124229.law extRefs_A20250124229_0 = expectedExtFaults_A20250124229_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 22, stk. 6", "A20250128629", "6", 0⟩, ⟨"§ 22, stk. 7", "A20250128629", "6", 0⟩, ⟨"§ 37, stk. 8", "A20250128629", "35", 6⟩, ⟨"§ 37, stk. 8", "A20250128629", "35", 7⟩, ⟨"§ 37, stk. 8", "A20250128629", "35", 8⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 85, stk. 1", "A20260040229", "7", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260042829_0 : List ExtParaRef := [⟨"§ 37 a, stk. 5", "A20260042829", "3", 1⟩]
def expectedExtFaults_A20260042829_0 : List ParaFault := []
theorem ext_verified_A20260042829_0 : checkExtParaRefsTo DkLaw.D.A20260042829.law extRefs_A20260042829_0 = expectedExtFaults_A20260042829_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 44, stk. 3", "A20260046529", "23 k", 2⟩, ⟨"§ 44, stk. 3", "A20260046529", "23 h", 3⟩, ⟨"§ 75, stk. 2", "A20260046529", "20", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.A20260054429
