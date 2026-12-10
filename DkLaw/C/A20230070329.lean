import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20210112229
import DkLaw.D.A20230033929
import DkLaw.D.A20240001229
import DkLaw.D.A20240100829
import DkLaw.D.A20250129429
import DkLaw.D.A20260089629

namespace DkLaw.C.A20230070329
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 13, stk. 8", "A20160171530", "3", 1⟩, ⟨"§ 13, stk. 8", "A20160171530", "21", 2⟩, ⟨"§ 13, stk. 8", "A20160171530", "21", 3⟩, ⟨"§ 13, stk. 8", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 15, stk. 5", "A20210112229", "5", 0⟩, ⟨"§ 15, stk. 5", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 3 b, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 3 b, stk. 2", "A20230033929", "39", 2⟩, ⟨"§ 7, stk. 5", "A20230033929", "39", 1⟩, ⟨"§ 9, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 11, stk. 1", "A20230033929", "11", 0⟩, ⟨"§ 11, stk. 1", "A20230033929", "62", 0⟩, ⟨"§ 12 a, stk. 2", "A20230033929", "11", 0⟩, ⟨"§ 44, stk. 5", "A20230033929", "60", 2⟩, ⟨"§ 55, stk. 4", "A20230033929", "40 e", 0⟩, ⟨"§ 56, stk. 3", "A20230033929", "29", 1⟩, ⟨"§ 57, stk. 1", "A20230033929", "49", 2⟩, ⟨"§ 65, stk. 1", "A20230033929", "7", 0⟩, ⟨"§ 65, stk. 1", "A20230033929", "29", 0⟩, ⟨"§ 65, stk. 1", "A20230033929", "31", 0⟩, ⟨"§ 65, stk. 1", "A20230033929", "32", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := [⟨"§ 57, stk. 1", "A20230033929 § 49, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 47, stk. 1", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 11 a, stk. 1", "A20240100829", "70 e", 4⟩, ⟨"§ 11 b, stk. 1", "A20240100829", "70 e", 4⟩, ⟨"§ 22, stk. 1", "A20240100829", "7", 0⟩, ⟨"§ 32, stk. 1", "A20240100829", "6", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20250129429", "79", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "79", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 44, stk. 5", "A20260089629", "143", 0⟩, ⟨"§ 44, stk. 5", "A20260089629", "154", 0⟩, ⟨"§ 55, stk. 1", "A20260089629", "74", 2⟩, ⟨"§ 55, stk. 1", "A20260089629", "75", 2⟩, ⟨"§ 55, stk. 1", "A20260089629", "75", 3⟩, ⟨"§ 55, stk. 1", "A20260089629", "75", 4⟩, ⟨"§ 65, stk. 1", "A20260089629", "213 c", 0⟩, ⟨"§ 71 b, stk. 1", "A20260089629", "157", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 71 b, stk. 1", "A20260089629 § 157", "repealed_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20230070329
