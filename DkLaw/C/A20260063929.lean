import DkLaw.Basic
import DkLaw.D.A20250005230
import DkLaw.D.A20250020629
import DkLaw.D.A20250033129
import DkLaw.D.A20260001329
import DkLaw.D.A20260040229
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829
import DkLaw.D.A20260084929
import DkLaw.D.A20260097629

namespace DkLaw.C.A20260063929
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20250005230", "33", 0⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 11 b", "A20250020629", "1 a", 0⟩, ⟨"§ 19, stk. 3", "A20250020629", "1 a", 0⟩, ⟨"§ 19, stk. 3", "A20250020629", "32", 0⟩, ⟨"§ 19 f, stk. 3", "A20250020629", "1", 2⟩, ⟨"§ 19 f, stk. 3", "A20250020629", "1", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20250033129", "6", 0⟩, ⟨"§ 1, stk. 4", "A20250033129", "7", 0⟩, ⟨"§ 4 a", "A20250033129", "5", 1⟩, ⟨"§ 5 d", "A20250033129", "8 d", 0⟩, ⟨"§ 12, stk. 1", "A20250033129", "115", 0⟩, ⟨"§ 12, stk. 1", "A20250033129", "117", 0⟩, ⟨"§ 12, stk. 1", "A20250033129", "118", 0⟩, ⟨"§ 12, stk. 1", "A20250033129", "118 a", 0⟩, ⟨"§ 15 f", "A20250033129", "55", 0⟩, ⟨"§ 15 f", "A20250033129", "56", 0⟩, ⟨"§ 15 f", "A20250033129", "58", 0⟩, ⟨"§ 19 l, stk. 2", "A20250033129", "36", 1⟩, ⟨"§ 19 l, stk. 2", "A20250033129", "37", 0⟩, ⟨"§ 20 a, stk. 3", "A20250033129", "226", 0⟩, ⟨"§ 20 a, stk. 3", "A20250033129", "229", 0⟩, ⟨"§ 21 f, stk. 3", "A20250033129", "28", 0⟩, ⟨"§ 21 f, stk. 3", "A20250033129", "29", 0⟩, ⟨"§ 21 i, stk. 1", "A20250033129", "37", 1⟩, ⟨"§ 21 i, stk. 1", "A20250033129", "37", 2⟩, ⟨"§ 21 i, stk. 1", "A20250033129", "37", 3⟩, ⟨"§ 21 j, stk. 2", "A20250033129", "37", 1⟩, ⟨"§ 21 j, stk. 3", "A20250033129", "37", 2⟩, ⟨"§ 21 j, stk. 3", "A20250033129", "37", 3⟩, ⟨"§ 21 o, stk. 1", "A20250033129", "31", 0⟩, ⟨"§ 21 o, stk. 3", "A20250033129", "28", 0⟩, ⟨"§ 21 o, stk. 3", "A20250033129", "29", 0⟩, ⟨"§ 21 q, stk. 7", "A20250033129", "42", 0⟩, ⟨"§ 21 q, stk. 7", "A20250033129", "44", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := [⟨"§ 5 d", "A20250033129 § 8 d", "missing_para"⟩]
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260001329", "60", 0⟩, ⟨"§ 23, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260040229", "3", 1⟩, ⟨"§ 18 a, stk. 2", "A20260040229", "7", 2⟩, ⟨"§ 18 a, stk. 2", "A20260040229", "7", 3⟩, ⟨"§ 18 a, stk. 2", "A20260040229", "7", 4⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 19 b, stk. 2", "A20260043229", "207", 3⟩, ⟨"§ 19 b, stk. 2", "A20260043229", "219", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260046829", "133", 0⟩, ⟨"§ 1, stk. 2", "A20260046829", "154", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 19 p, stk. 3", "A20260084929", "35 i", 2⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 19 o, stk. 2", "A20260097629", "2", 1⟩, ⟨"§ 19 o, stk. 2", "A20260097629", "15", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20260063929
