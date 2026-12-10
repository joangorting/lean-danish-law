import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20190112129
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229
import DkLaw.D.A20240092329
import DkLaw.D.A20250106529
import DkLaw.D.A20260084229
import DkLaw.D.A20260097029

namespace DkLaw.C.A20260096429
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 77, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 77, stk. 1", "A20160171530", "39", 2⟩, ⟨"§ 77, stk. 1", "A20160171530", "72", 0⟩, ⟨"§ 77, stk. 1", "A20160171530", "73", 2⟩, ⟨"§ 77, stk. 1", "A20160171530", "73 a", 0⟩, ⟨"§ 77, stk. 1", "A20160171530", "73 b", 0⟩, ⟨"§ 77, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 77, stk. 3", "A20160171530", "21", 2⟩, ⟨"§ 77, stk. 3", "A20160171530", "21", 3⟩, ⟨"§ 77, stk. 3", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := [⟨"§ 77, stk. 1", "A20160171530 § 39, stk. 2", "stk_out_of_range"⟩, ⟨"§ 77, stk. 1", "A20160171530 § 73, stk. 2", "stk_out_of_range"⟩, ⟨"§ 77, stk. 1", "A20160171530 § 73 a", "missing_para"⟩, ⟨"§ 77, stk. 1", "A20160171530 § 73 b", "missing_para"⟩]
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 73 a", "A20190112129", "10", 0⟩, ⟨"§ 73 b", "A20190112129", "10", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 22, stk. 5", "A20240043529", "99", 0⟩, ⟨"§ 22, stk. 5", "A20240043529", "102", 0⟩, ⟨"§ 75, stk. 2", "A20240043529", "51", 1⟩, ⟨"§ 75, stk. 2", "A20240043529", "51", 3⟩, ⟨"§ 75, stk. 2", "A20240043529", "51", 4⟩, ⟨"§ 75, stk. 2", "A20240043529", "51", 5⟩, ⟨"§ 75, stk. 2", "A20240043529", "51", 6⟩, ⟨"§ 75, stk. 2", "A20240043529", "51", 7⟩, ⟨"§ 75, stk. 2", "A20240043529", "52", 0⟩, ⟨"§ 75, stk. 2", "A20240043529", "56", 0⟩, ⟨"§ 75, stk. 2", "A20240043529", "58 a", 0⟩, ⟨"§ 75, stk. 2", "A20240043529", "66", 0⟩, ⟨"§ 76, stk. 3", "A20240043529", "51", 0⟩, ⟨"§ 76, stk. 3", "A20240043529", "56", 0⟩, ⟨"§ 76, stk. 3", "A20240043529", "58 a", 0⟩, ⟨"§ 76, stk. 3", "A20240043529", "66", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := [⟨"§ 75, stk. 2", "A20240043529 § 51, stk. 4", "stk_out_of_range"⟩, ⟨"§ 75, stk. 2", "A20240043529 § 51, stk. 5", "stk_out_of_range"⟩, ⟨"§ 75, stk. 2", "A20240043529 § 51, stk. 6", "stk_out_of_range"⟩, ⟨"§ 75, stk. 2", "A20240043529 § 51, stk. 7", "stk_out_of_range"⟩, ⟨"§ 75, stk. 2", "A20240043529 § 58 a", "missing_para"⟩, ⟨"§ 76, stk. 3", "A20240043529 § 58 a", "missing_para"⟩]
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 50 a, stk. 1", "A20240057229", "34", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 38 a", "A20240092329", "7", 0⟩, ⟨"§ 38 a", "A20240092329", "11", 0⟩, ⟨"§ 38 h, stk. 4", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250106529_0 : List ExtParaRef := [⟨"§ 38 k, stk. 1", "A20250106529", "16 a", 2⟩]
def expectedExtFaults_A20250106529_0 : List ParaFault := []
theorem ext_verified_A20250106529_0 : checkExtParaRefsTo DkLaw.D.A20250106529.law extRefs_A20250106529_0 = expectedExtFaults_A20250106529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 38 k, stk. 1", "A20260084229", "35", 0⟩, ⟨"§ 38 l, stk. 1", "A20260084229", "35 c", 0⟩, ⟨"§ 52, stk. 4", "A20260084229", "19", 0⟩, ⟨"§ 52, stk. 4", "A20260084229", "33", 0⟩, ⟨"§ 94, stk. 4", "A20260084229", "83 a", 4⟩, ⟨"§ 94, stk. 4", "A20260084229", "83 a", 5⟩, ⟨"§ 94, stk. 4", "A20260084229", "83 a", 6⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 33, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20260096429
