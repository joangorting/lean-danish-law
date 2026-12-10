import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20200011629
import DkLaw.D.A20240043529
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20240123029
import DkLaw.D.A20250057029
import DkLaw.D.A20260045329

namespace DkLaw.C.A20240057229
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20160117829", "22", 3⟩, ⟨"§ 20, stk. 2", "A20160117829", "10 a", 0⟩, ⟨"§ 41, stk. 1", "A20160117829", "2", 1⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 36, stk. 1", "A20200011629", "10", 1⟩, ⟨"§ 36, stk. 1", "A20200011629", "10", 3⟩, ⟨"§ 36, stk. 1", "A20200011629", "6", 1⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := []
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 47, stk. 3", "A20240043529", "99", 0⟩, ⟨"§ 47, stk. 3", "A20240043529", "102", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 4 a, stk. 2", "A20240092729", "8", 0⟩, ⟨"§ 4 a, stk. 2", "A20240092729", "15", 0⟩, ⟨"§ 15, stk. 5", "A20240092729", "16", 1⟩, ⟨"§ 15, stk. 5", "A20240092729", "17", 1⟩, ⟨"§ 15, stk. 5", "A20240092729", "18", 1⟩, ⟨"§ 15, stk. 5", "A20240092729", "19", 0⟩, ⟨"§ 15, stk. 5", "A20240092729", "65", 1⟩, ⟨"§ 15, stk. 5", "A20240092729", "65", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 11 e, stk. 1", "A20240114929", "11 a", 1⟩, ⟨"§ 11 e, stk. 1", "A20240114929", "11 a", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20240123029", "5 a", 0⟩, ⟨"§ 11 e, stk. 1", "A20240123029", "5 a", 0⟩, ⟨"§ 13, stk. 1", "A20240123029", "5 a", 0⟩, ⟨"§ 29 a, stk. 1", "A20240123029", "5 a", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 37, stk. 6", "A20250057029", "55", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 5 u, stk. 1", "A20260045329", "12", 1⟩, ⟨"§ 5 u, stk. 2", "A20260045329", "12", 1⟩, ⟨"§ 5 u, stk. 3", "A20260045329", "12", 1⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

end DkLaw.C.A20240057229
