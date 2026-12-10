import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20190112129
import DkLaw.D.A20210143630
import DkLaw.D.A20240092329
import DkLaw.D.A20250129829
import DkLaw.D.A20250174129

namespace DkLaw.C.A20240014729
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 51, stk. 1", "A20160171530", "26", 0⟩, ⟨"§ 51, stk. 1", "A20160171530", "45 a", 0⟩, ⟨"§ 51, stk. 1", "A20160171530", "19 b", 3⟩, ⟨"§ 51, stk. 1", "A20160171530", "34 a", 3⟩, ⟨"§ 51, stk. 1", "A20160171530", "30", 1⟩, ⟨"§ 51, stk. 1", "A20160171530", "33", 2⟩, ⟨"§ 51, stk. 1", "A20160171530", "33", 4⟩, ⟨"§ 51, stk. 3", "A20160171530", "21", 2⟩, ⟨"§ 51, stk. 3", "A20160171530", "21", 3⟩, ⟨"§ 51, stk. 3", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := [⟨"§ 51, stk. 1", "A20160171530 § 45 a", "missing_para"⟩, ⟨"§ 51, stk. 1", "A20160171530 § 19 b", "missing_para"⟩, ⟨"§ 51, stk. 1", "A20160171530 § 34 a", "missing_para"⟩, ⟨"§ 51, stk. 1", "A20160171530 § 33, stk. 2", "stk_out_of_range"⟩, ⟨"§ 51, stk. 1", "A20160171530 § 33, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 45 a", "A20190112129", "10", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"§ 58 c, stk. 3", "A20210143630", "2", 0⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 47 a", "A20240092329", "7", 0⟩, ⟨"§ 47 a", "A20240092329", "11", 0⟩, ⟨"§ 47 b, stk. 5", "A20240092329", "47 e", 0⟩, ⟨"§ 47 b, stk. 5", "A20240092329", "47 g", 0⟩, ⟨"§ 47 c, stk. 4", "A20240092329", "7", 0⟩, ⟨"§ 47 c, stk. 4", "A20240092329", "10", 0⟩, ⟨"§ 47 c, stk. 4", "A20240092329", "11", 0⟩, ⟨"§ 47 j", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := [⟨"§ 47 b, stk. 5", "A20240092329 § 47 e", "missing_para"⟩, ⟨"§ 47 b, stk. 5", "A20240092329 § 47 g", "missing_para"⟩]
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 45 c, stk. 2", "A20250129829", "832", 0⟩, ⟨"§ 45 c, stk. 2", "A20250129829", "834", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 37 a", "A20250174129", "9", 2⟩, ⟨"§ 37 a", "A20250174129", "10", 2⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.A20240014729
