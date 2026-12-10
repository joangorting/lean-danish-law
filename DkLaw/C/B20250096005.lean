import DkLaw.Basic
import DkLaw.D.A20050076629
import DkLaw.D.A20210112229
import DkLaw.D.A20240124329
import DkLaw.D.A20250129829
import DkLaw.D.A20260043229
import DkLaw.D.A20260097029

namespace DkLaw.C.B20250096005
open DkLaw

def extRefs_A20050076629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20050076629", "2", 1⟩]
def expectedExtFaults_A20050076629_0 : List ParaFault := []
theorem ext_verified_A20050076629_0 : checkExtParaRefsTo DkLaw.D.A20050076629.law extRefs_A20050076629_0 = expectedExtFaults_A20050076629_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20210112229", "9", 0⟩, ⟨"§ 5, stk. 1", "A20210112229", "6", 0⟩, ⟨"§ 26", "A20210112229", "36", 1⟩, ⟨"§ 26", "A20210112229", "36", 4⟩, ⟨"§ 26", "A20210112229", "36", 2⟩, ⟨"§ 39, stk. 2", "A20210112229", "35", 2⟩, ⟨"§ 42, stk. 1", "A20210112229", "35", 1⟩, ⟨"§ 42, stk. 5", "A20210112229", "35", 4⟩, ⟨"§ 54", "A20210112229", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20210112229", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20210112229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20210112229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20210112229", "40", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := [⟨"§ 26", "A20210112229 § 36, stk. 4", "stk_out_of_range"⟩, ⟨"§ 26", "A20210112229 § 36, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 40, stk. 1", "A20240124329", "2", 1⟩, ⟨"§ 40, stk. 1", "A20240124329", "3", 0⟩, ⟨"§ 40, stk. 1", "A20240124329", "4", 0⟩, ⟨"§ 40, stk. 1", "A20240124329", "8", 0⟩, ⟨"§ 40, stk. 1", "A20240124329", "10 a", 0⟩, ⟨"§ 40, stk. 1", "A20240124329", "11 a", 0⟩, ⟨"§ 40, stk. 1", "A20240124329", "12 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250129829", "478", 1⟩, ⟨"§ 18, stk. 2", "A20250129829", "127", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 35, stk. 3", "A20260043229", "207", 0⟩, ⟨"§ 35, stk. 3", "A20260043229", "213", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 40, stk. 1", "A20260097029", "33 b", 0⟩, ⟨"§ 40, stk. 1", "A20260097029", "33 e", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20250096005
