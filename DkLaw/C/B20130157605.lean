import DkLaw.Basic
import DkLaw.D.A20170100229
import DkLaw.D.A20240033529
import DkLaw.D.A20240124329
import DkLaw.D.A20260080729
import DkLaw.D.A20260080829

namespace DkLaw.C.B20130157605
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 40", "A20170100229", "8", 0⟩, ⟨"§ 40", "A20170100229", "2 b", 0⟩, ⟨"§ 40", "A20170100229", "2 a", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 40", "A20240033529", "42", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20240124329", "10 a", 0⟩, ⟨"§ 6, stk. 5", "A20240124329", "12 a", 0⟩, ⟨"§ 6, stk. 5", "A20240124329", "29 a", 0⟩, ⟨"§ 6, stk. 7", "A20240124329", "10 a", 0⟩, ⟨"§ 6, stk. 7", "A20240124329", "12 a", 0⟩, ⟨"§ 6, stk. 7", "A20240124329", "29 a", 0⟩, ⟨"§ 7, stk. 3", "A20240124329", "10 a", 0⟩, ⟨"§ 7, stk. 3", "A20240124329", "12 a", 0⟩, ⟨"§ 7, stk. 3", "A20240124329", "29 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 53, stk. 2", "A20260080729", "2", 2⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260080829", "74 a", 0⟩, ⟨"§ 2, stk. 1", "A20260080829", "75", 1⟩, ⟨"§ 2, stk. 3", "A20260080829", "74", 0⟩, ⟨"§ 4, stk. 1", "A20260080829", "74", 0⟩, ⟨"§ 5, stk. 1", "A20260080829", "74 j", 8⟩, ⟨"§ 5, stk. 3", "A20260080829", "74 j", 8⟩, ⟨"§ 5, stk. 3", "A20260080829", "74 k", 0⟩, ⟨"§ 6, stk. 1", "A20260080829", "74", 0⟩, ⟨"§ 6, stk. 5", "A20260080829", "74 j", 5⟩, ⟨"§ 7, stk. 3", "A20260080829", "74 j", 5⟩, ⟨"§ 8, stk. 1", "A20260080829", "74 j", 8⟩, ⟨"§ 8, stk. 3", "A20260080829", "74 j", 8⟩, ⟨"§ 8, stk. 3", "A20260080829", "74 j", 9⟩, ⟨"§ 10, stk. 1", "A20260080829", "74 l", 0⟩, ⟨"§ 10, stk. 4", "A20260080829", "75", 0⟩, ⟨"§ 10, stk. 4", "A20260080829", "75", 5⟩, ⟨"§ 12, stk. 5", "A20260080829", "74 e", 3⟩, ⟨"§ 12, stk. 6", "A20260080829", "74 m", 12⟩, ⟨"§ 12, stk. 9", "A20260080829", "74 m", 10⟩, ⟨"§ 12, stk. 9", "A20260080829", "74 m", 1⟩, ⟨"§ 12, stk. 9", "A20260080829", "74 m", 2⟩, ⟨"§ 12, stk. 9", "A20260080829", "74 m", 3⟩, ⟨"§ 12, stk. 9", "A20260080829", "74 m", 4⟩, ⟨"§ 12, stk. 9", "A20260080829", "74 m", 5⟩, ⟨"§ 12, stk. 9", "A20260080829", "74 m", 6⟩, ⟨"§ 13, stk. 1", "A20260080829", "74 m", 15⟩, ⟨"§ 13, stk. 1", "A20260080829", "74 m", 17⟩, ⟨"§ 14, stk. 2", "A20260080829", "47", 0⟩, ⟨"§ 14, stk. 2", "A20260080829", "74 l", 0⟩, ⟨"§ 14, stk. 3", "A20260080829", "75", 0⟩, ⟨"§ 14, stk. 3", "A20260080829", "75", 5⟩, ⟨"§ 15, stk. 1", "A20260080829", "74 a", 0⟩, ⟨"§ 15, stk. 1", "A20260080829", "75", 0⟩, ⟨"§ 15, stk. 1", "A20260080829", "74 c", 0⟩, ⟨"§ 16, stk. 3", "A20260080829", "61", 3⟩, ⟨"§ 16, stk. 4", "A20260080829", "74 a", 8⟩, ⟨"§ 16, stk. 4", "A20260080829", "74", 0⟩, ⟨"§ 18, stk. 2", "A20260080829", "58", 0⟩, ⟨"§ 18, stk. 2", "A20260080829", "60", 0⟩, ⟨"§ 18, stk. 2", "A20260080829", "73", 0⟩, ⟨"§ 20, stk. 1", "A20260080829", "74 j", 6⟩, ⟨"§ 20, stk. 1", "A20260080829", "74 j", 8⟩, ⟨"§ 20, stk. 2", "A20260080829", "74 k", 0⟩, ⟨"§ 20, stk. 2", "A20260080829", "74 j", 6⟩, ⟨"§ 20, stk. 3", "A20260080829", "74 j", 7⟩, ⟨"§ 21, stk. 1", "A20260080829", "74 j", 8⟩, ⟨"§ 21, stk. 1", "A20260080829", "74 j", 10⟩, ⟨"§ 21, stk. 2", "A20260080829", "74 k", 0⟩, ⟨"§ 21, stk. 2", "A20260080829", "74 j", 10⟩, ⟨"§ 21, stk. 3", "A20260080829", "74 j", 11⟩, ⟨"§ 37", "A20260080829", "61", 2⟩, ⟨"§ 52, stk. 1", "A20260080829", "74 a", 1⟩, ⟨"§ 52, stk. 1", "A20260080829", "75", 1⟩, ⟨"§ 52, stk. 3", "A20260080829", "74 a", 2⟩, ⟨"§ 52, stk. 3", "A20260080829", "74 a", 3⟩, ⟨"§ 52, stk. 3", "A20260080829", "74 a", 4⟩, ⟨"§ 52, stk. 3", "A20260080829", "74 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 c", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 i", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 j", 13⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 k", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 l", 15⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 m", 19⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 n", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 n", 11⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 o", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 p", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "75", 8⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 13, stk. 1", "A20260080829 § 74 m, stk. 17", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260080829 § 74 c, stk. 6", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260080829 § 74 j, stk. 13", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260080829 § 74 l, stk. 15", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260080829 § 74 m, stk. 19", "stk_out_of_range"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20130157605
