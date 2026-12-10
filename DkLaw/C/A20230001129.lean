import DkLaw.Basic
import DkLaw.D.A20190042629
import DkLaw.D.A20210128429
import DkLaw.D.A20210134729
import DkLaw.D.A20210180729
import DkLaw.D.A20230151029
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20250150029
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A20230001129
open DkLaw

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 1 a, stk. 1", "A20190042629", "36", 1⟩, ⟨"§ 1 a, stk. 1", "A20190042629", "37", 1⟩, ⟨"§ 1 a, stk. 3", "A20190042629", "28", 3⟩, ⟨"§ 1 a, stk. 3", "A20190042629", "6", 1⟩, ⟨"§ 1 a, stk. 3", "A20190042629", "38", 0⟩, ⟨"§ 12, stk. 1", "A20190042629", "5", 2⟩, ⟨"§ 13 a, stk. 1", "A20190042629", "36", 0⟩, ⟨"§ 13 a, stk. 2", "A20190042629", "5", 2⟩, ⟨"§ 13 a, stk. 4", "A20190042629", "39", 2⟩, ⟨"§ 13 a, stk. 5", "A20190042629", "39", 3⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20210128429", "20", 0⟩, ⟨"§ 22, stk. 4", "A20210128429", "20", 0⟩, ⟨"§ 31, stk. 1", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 36, stk. 6", "A20210134729", "35", 0⟩, ⟨"§ 36, stk. 6", "A20210134729", "37", 0⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20210180729", "14", 0⟩, ⟨"§ 10, stk. 1", "A20210180729", "31", 0⟩, ⟨"§ 10, stk. 1", "A20210180729", "32", 0⟩, ⟨"§ 10, stk. 2", "A20210180729", "66", 0⟩, ⟨"§ 10, stk. 2", "A20210180729", "68", 0⟩, ⟨"§ 12, stk. 2", "A20210180729", "93", 0⟩, ⟨"§ 12, stk. 3", "A20210180729", "94", 0⟩, ⟨"§ 12, stk. 4", "A20210180729", "33", 3⟩, ⟨"§ 17, stk. 1", "A20210180729", "79", 0⟩, ⟨"§ 17, stk. 1", "A20210180729", "80", 0⟩, ⟨"§ 26, stk. 2", "A20210180729", "81", 0⟩, ⟨"§ 26, stk. 2", "A20210180729", "83", 2⟩, ⟨"§ 35, stk. 1", "A20210180729", "80", 3⟩, ⟨"§ 35, stk. 2", "A20210180729", "80", 3⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230151029", "74", 0⟩, ⟨"§ 3, stk. 1", "A20230151029", "76", 0⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 28, stk. 1", "A20240046029", "33 d", 0⟩, ⟨"§ 36, stk. 1", "A20240046029", "33 c", 1⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240124329", "25", 1⟩, ⟨"§ 3, stk. 1", "A20240124329", "29", 1⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 41, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 42, stk. 2", "A20250129829", "895", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250150029", "8 a", 0⟩, ⟨"§ 3, stk. 1", "A20250150029", "12", 0⟩, ⟨"§ 11", "A20250150029", "16 k", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260084929", "35 c", 0⟩, ⟨"§ 3, stk. 1", "A20260084929", "35 f", 0⟩, ⟨"§ 23 a, stk. 1", "A20260084929", "34", 1⟩, ⟨"§ 23 a, stk. 1", "A20260084929", "34", 5⟩, ⟨"§ 23 a, stk. 1", "A20260084929", "34", 6⟩, ⟨"§ 36, stk. 1", "A20260084929", "34", 1⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 36, stk. 1", "A20260098429", "11 b", 2⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20230001129
