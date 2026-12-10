import DkLaw.Basic
import DkLaw.D.A20030121430
import DkLaw.D.A20130045730
import DkLaw.D.A20130045830
import DkLaw.D.A20130160430
import DkLaw.D.A20180111529
import DkLaw.D.A20200135429
import DkLaw.D.A20240157530
import DkLaw.D.A20250031829
import DkLaw.D.A20250031929
import DkLaw.D.A20250101729
import DkLaw.D.A20250105429

namespace DkLaw.C.A20250174730
open DkLaw

def extRefs_A20030121430_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20030121430", "2", 0⟩, ⟨"§ 13, stk. 3", "A20030121430", "3", 0⟩]
def expectedExtFaults_A20030121430_0 : List ParaFault := []
theorem ext_verified_A20030121430_0 : checkExtParaRefsTo DkLaw.D.A20030121430.law extRefs_A20030121430_0 = expectedExtFaults_A20030121430_0 := by decide +kernel

def extRefs_A20130045730_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20130045730", "8", 0⟩]
def expectedExtFaults_A20130045730_0 : List ParaFault := []
theorem ext_verified_A20130045730_0 : checkExtParaRefsTo DkLaw.D.A20130045730.law extRefs_A20130045730_0 = expectedExtFaults_A20130045730_0 := by decide +kernel

def extRefs_A20130045830_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20130045830", "10", 0⟩]
def expectedExtFaults_A20130045830_0 : List ParaFault := []
theorem ext_verified_A20130045830_0 : checkExtParaRefsTo DkLaw.D.A20130045830.law extRefs_A20130045830_0 = expectedExtFaults_A20130045830_0 := by decide +kernel

def extRefs_A20130160430_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20130160430", "19", 0⟩, ⟨"§ 13, stk. 3", "A20130160430", "17", 0⟩]
def expectedExtFaults_A20130160430_0 : List ParaFault := []
theorem ext_verified_A20130160430_0 : checkExtParaRefsTo DkLaw.D.A20130160430.law extRefs_A20130160430_0 = expectedExtFaults_A20130160430_0 := by decide +kernel

def extRefs_A20180111529_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20180111529", "44", 3⟩, ⟨"§ 13, stk. 3", "A20180111529", "44", 4⟩, ⟨"§ 13, stk. 3", "A20180111529", "51 c", 0⟩, ⟨"§ 13, stk. 3", "A20180111529", "53", 3⟩]
def expectedExtFaults_A20180111529_0 : List ParaFault := [⟨"§ 13, stk. 3", "A20180111529 § 51 c", "missing_para"⟩]
theorem ext_verified_A20180111529_0 : checkExtParaRefsTo DkLaw.D.A20180111529.law extRefs_A20180111529_0 = expectedExtFaults_A20180111529_0 := by decide +kernel

def extRefs_A20200135429_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20200135429", "24", 0⟩]
def expectedExtFaults_A20200135429_0 : List ParaFault := []
theorem ext_verified_A20200135429_0 : checkExtParaRefsTo DkLaw.D.A20200135429.law extRefs_A20200135429_0 = expectedExtFaults_A20200135429_0 := by decide +kernel

def extRefs_A20240157530_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20240157530", "7", 0⟩, ⟨"§ 13, stk. 3", "A20240157530", "9", 0⟩]
def expectedExtFaults_A20240157530_0 : List ParaFault := []
theorem ext_verified_A20240157530_0 : checkExtParaRefsTo DkLaw.D.A20240157530.law extRefs_A20240157530_0 = expectedExtFaults_A20240157530_0 := by decide +kernel

def extRefs_A20250031829_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20250031829", "12 a", 0⟩]
def expectedExtFaults_A20250031829_0 : List ParaFault := []
theorem ext_verified_A20250031829_0 : checkExtParaRefsTo DkLaw.D.A20250031829.law extRefs_A20250031829_0 = expectedExtFaults_A20250031829_0 := by decide +kernel

def extRefs_A20250031929_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20250031929", "15 c", 5⟩, ⟨"§ 13, stk. 3", "A20250031929", "24", 3⟩, ⟨"§ 13, stk. 3", "A20250031929", "31 a", 0⟩]
def expectedExtFaults_A20250031929_0 : List ParaFault := []
theorem ext_verified_A20250031929_0 : checkExtParaRefsTo DkLaw.D.A20250031929.law extRefs_A20250031929_0 = expectedExtFaults_A20250031929_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20250101729", "17 b", 2⟩, ⟨"§ 13, stk. 3", "A20250101729", "34", 0⟩, ⟨"§ 13, stk. 3", "A20250101729", "37", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

end DkLaw.C.A20250174730
