import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20180170530
import DkLaw.D.A20210112229
import DkLaw.D.A20220032430
import DkLaw.D.A20240100629
import DkLaw.D.A20240101429
import DkLaw.D.A20240165130
import DkLaw.D.A20250103829
import DkLaw.D.A20250122129
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260024229
import DkLaw.D.A20260053529
import DkLaw.D.A20260064129
import DkLaw.D.A20260066229
import DkLaw.D.A20260066929
import DkLaw.D.A20260068029
import DkLaw.D.A20260087029
import DkLaw.D.A20260094029
import DkLaw.D.A20260095329
import DkLaw.D.A20260098229

namespace DkLaw.C.A20260064229
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 48, stk. 2", "A20140043329", "25", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20180170530", "54", 3⟩, ⟨"§ 32, stk. 4", "A20180170530", "31", 0⟩, ⟨"§ 35, stk. 4", "A20180170530", "13", 0⟩, ⟨"§ 35, stk. 4", "A20180170530", "14", 0⟩, ⟨"§ 38, stk. 4", "A20180170530", "54", 3⟩, ⟨"§ 39, stk. 1", "A20180170530", "12", 0⟩, ⟨"§ 39, stk. 1", "A20180170530", "13", 0⟩, ⟨"§ 45, stk. 1", "A20180170530", "13", 1⟩, ⟨"§ 45, stk. 1", "A20180170530", "14", 0⟩, ⟨"§ 46, stk. 1", "A20180170530", "54", 3⟩, ⟨"§ 46, stk. 3", "A20180170530", "31", 0⟩, ⟨"§ 47, stk. 2", "A20180170530", "31", 0⟩, ⟨"§ 47, stk. 5", "A20180170530", "10", 0⟩, ⟨"§ 47, stk. 5", "A20180170530", "11", 0⟩, ⟨"§ 52, stk. 1", "A20180170530", "13", 0⟩, ⟨"§ 52, stk. 1", "A20180170530", "14", 0⟩, ⟨"§ 67, stk. 1", "A20180170530", "14", 0⟩, ⟨"§ 67, stk. 4", "A20180170530", "31", 0⟩, ⟨"§ 67, stk. 4", "A20180170530", "13", 0⟩, ⟨"§ 67, stk. 4", "A20180170530", "14", 0⟩, ⟨"§ 69, stk. 1", "A20180170530", "14", 0⟩, ⟨"§ 70, stk. 2", "A20180170530", "31", 0⟩, ⟨"§ 70, stk. 2", "A20180170530", "13", 0⟩, ⟨"§ 75", "A20180170530", "14", 0⟩, ⟨"§ 76", "A20180170530", "14", 0⟩, ⟨"§ 95, stk. 1", "A20180170530", "13", 0⟩, ⟨"§ 95, stk. 1", "A20180170530", "14", 0⟩, ⟨"§ 95, stk. 4", "A20180170530", "13", 0⟩, ⟨"§ 95, stk. 4", "A20180170530", "14", 0⟩, ⟨"§ 95, stk. 5", "A20180170530", "13", 1⟩, ⟨"§ 96, stk. 2", "A20180170530", "31", 0⟩, ⟨"§ 98, stk. 4", "A20180170530", "24", 0⟩, ⟨"§ 107", "A20180170530", "32", 0⟩, ⟨"§ 111, stk. 3", "A20180170530", "13", 0⟩, ⟨"§ 111, stk. 3", "A20180170530", "14", 0⟩, ⟨"§ 114, stk. 2", "A20180170530", "13", 1⟩, ⟨"§ 115, stk. 1", "A20180170530", "14", 2⟩, ⟨"§ 115, stk. 1", "A20180170530", "14", 3⟩, ⟨"§ 115, stk. 1", "A20180170530", "14", 4⟩, ⟨"§ 115, stk. 2", "A20180170530", "14", 0⟩, ⟨"§ 118", "A20180170530", "14", 0⟩, ⟨"§ 130, stk. 3", "A20180170530", "42", 1⟩, ⟨"§ 139, stk. 2", "A20180170530", "12", 0⟩, ⟨"§ 139, stk. 2", "A20180170530", "13", 3⟩, ⟨"§ 139, stk. 2", "A20180170530", "13", 4⟩, ⟨"§ 139, stk. 3", "A20180170530", "24", 1⟩, ⟨"§ 139, stk. 3", "A20180170530", "14", 0⟩, ⟨"§ 143, stk. 2", "A20180170530", "12", 0⟩, ⟨"§ 143, stk. 2", "A20180170530", "13", 0⟩, ⟨"§ 143, stk. 2", "A20180170530", "14", 0⟩, ⟨"§ 143, stk. 2", "A20180170530", "14", 2⟩, ⟨"§ 143, stk. 2", "A20180170530", "14", 3⟩, ⟨"§ 143, stk. 2", "A20180170530", "14", 4⟩, ⟨"§ 143, stk. 2", "A20180170530", "15", 1⟩, ⟨"§ 143, stk. 2", "A20180170530", "16", 1⟩, ⟨"§ 143, stk. 2", "A20180170530", "17", 1⟩, ⟨"§ 143, stk. 2", "A20180170530", "18", 1⟩, ⟨"§ 143, stk. 2", "A20180170530", "18", 2⟩, ⟨"§ 143, stk. 2", "A20180170530", "24", 1⟩, ⟨"§ 143, stk. 2", "A20180170530", "32", 1⟩, ⟨"§ 143, stk. 2", "A20180170530", "32", 2⟩, ⟨"§ 143, stk. 7", "A20180170530", "12", 0⟩, ⟨"§ 143, stk. 7", "A20180170530", "13", 0⟩, ⟨"§ 143, stk. 7", "A20180170530", "14", 0⟩, ⟨"§ 143, stk. 7", "A20180170530", "14", 2⟩, ⟨"§ 143, stk. 7", "A20180170530", "14", 3⟩, ⟨"§ 143, stk. 7", "A20180170530", "14", 4⟩, ⟨"§ 143, stk. 7", "A20180170530", "32", 1⟩, ⟨"§ 143, stk. 8", "A20180170530", "12", 0⟩, ⟨"§ 143, stk. 8", "A20180170530", "13", 0⟩, ⟨"§ 143, stk. 8", "A20180170530", "14", 0⟩, ⟨"§ 151, stk. 5", "A20180170530", "12", 0⟩, ⟨"§ 151, stk. 5", "A20180170530", "13", 0⟩, ⟨"§ 151, stk. 5", "A20180170530", "14", 0⟩, ⟨"§ 151, stk. 6", "A20180170530", "13", 0⟩, ⟨"§ 151, stk. 6", "A20180170530", "14", 0⟩, ⟨"§ 156, stk. 3", "A20180170530", "12", 0⟩, ⟨"§ 156, stk. 3", "A20180170530", "14", 0⟩, ⟨"§ 171 c, stk. 1", "A20180170530", "31", 0⟩, ⟨"§ 171 c, stk. 1", "A20180170530", "32", 0⟩, ⟨"§ 171 c, stk. 1", "A20180170530", "34", 2⟩, ⟨"§ 187, stk. 1", "A20180170530", "14", 0⟩, ⟨"§ 187, stk. 2", "A20180170530", "14", 0⟩, ⟨"§ 198, stk. 1", "A20180170530", "13", 1⟩, ⟨"§ 198, stk. 1", "A20180170530", "14", 0⟩, ⟨"§ 198, stk. 1", "A20180170530", "17", 0⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := []
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 150, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 150, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20220032430_0 : List ExtParaRef := [⟨"§ 213, stk. 1", "A20220032430", "41", 0⟩, ⟨"§ 213, stk. 2", "A20220032430", "41", 0⟩, ⟨"§ 213, stk. 3", "A20220032430", "41", 0⟩, ⟨"§ 213, stk. 4", "A20220032430", "41", 0⟩]
def expectedExtFaults_A20220032430_0 : List ParaFault := []
theorem ext_verified_A20220032430_0 : checkExtParaRefsTo DkLaw.D.A20220032430.law extRefs_A20220032430_0 = expectedExtFaults_A20220032430_0 := by decide +kernel

def extRefs_A20240100629_0 : List ExtParaRef := [⟨"§ 140, stk. 1", "A20240100629", "11", 1⟩, ⟨"§ 140, stk. 1", "A20240100629", "11", 2⟩, ⟨"§ 140, stk. 1", "A20240100629", "15", 1⟩, ⟨"§ 140, stk. 3", "A20240100629", "15", 1⟩, ⟨"§ 142, stk. 1", "A20240100629", "11", 1⟩, ⟨"§ 142, stk. 1", "A20240100629", "11", 2⟩, ⟨"§ 142, stk. 1", "A20240100629", "15", 1⟩, ⟨"§ 142, stk. 3", "A20240100629", "15", 1⟩, ⟨"§ 142, stk. 4", "A20240100629", "11", 1⟩, ⟨"§ 142, stk. 4", "A20240100629", "11", 2⟩, ⟨"§ 142, stk. 4", "A20240100629", "15", 1⟩, ⟨"§ 143, stk. 1", "A20240100629", "11", 1⟩, ⟨"§ 143, stk. 1", "A20240100629", "11", 2⟩, ⟨"§ 143, stk. 1", "A20240100629", "15", 1⟩, ⟨"§ 143, stk. 2", "A20240100629", "11", 2⟩, ⟨"§ 143, stk. 2", "A20240100629", "15", 0⟩, ⟨"§ 146, stk. 2", "A20240100629", "15", 1⟩]
def expectedExtFaults_A20240100629_0 : List ParaFault := []
theorem ext_verified_A20240100629_0 : checkExtParaRefsTo DkLaw.D.A20240100629.law extRefs_A20240100629_0 = expectedExtFaults_A20240100629_0 := by decide +kernel

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 62, stk. 2", "A20240101429", "16", 0⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 80, stk. 3", "A20240165130", "23", 0⟩, ⟨"§ 80, stk. 3", "A20240165130", "26", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 84, stk. 1", "A20250103829", "65", 0⟩, ⟨"§ 84, stk. 1", "A20250103829", "66", 0⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 88, stk. 3", "A20250122129", "50", 1⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 20, stk. 2", "A20250129429", "81 a", 0⟩, ⟨"§ 62, stk. 2", "A20250129429", "74 a", 0⟩, ⟨"§ 100, stk. 5", "A20250129429", "74 a", 0⟩, ⟨"§ 127, stk. 1", "A20250129429", "74 a", 0⟩, ⟨"§ 128", "A20250129429", "74 a", 0⟩, ⟨"§ 129, stk. 1", "A20250129429", "74 a", 0⟩, ⟨"§ 210 a", "A20250129429", "156", 0⟩, ⟨"§ 210 a", "A20250129429", "157", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 62, stk. 2", "A20250129829", "765", 0⟩, ⟨"§ 150, stk. 4", "A20250129829", "60", 0⟩, ⟨"§ 150, stk. 4", "A20250129829", "61", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20260024229", "4", 0⟩, ⟨"§ 43, stk. 2", "A20260024229", "5", 0⟩, ⟨"§ 157, stk. 3", "A20260024229", "3", 1⟩, ⟨"§ 158, stk. 3", "A20260024229", "2", 0⟩, ⟨"§ 164", "A20260024229", "4", 0⟩, ⟨"§ 185", "A20260024229", "4", 0⟩, ⟨"§ 185", "A20260024229", "2", 0⟩, ⟨"§ 185", "A20260024229", "5", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260053529_0 : List ExtParaRef := [⟨"§ 99", "A20260053529", "4", 3⟩]
def expectedExtFaults_A20260053529_0 : List ParaFault := []
theorem ext_verified_A20260053529_0 : checkExtParaRefsTo DkLaw.D.A20260053529.law extRefs_A20260053529_0 = expectedExtFaults_A20260053529_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260064129", "90", 0⟩, ⟨"§ 11, stk. 1", "A20260064129", "114", 0⟩, ⟨"§ 13, stk. 6", "A20260064129", "194", 2⟩, ⟨"§ 20, stk. 1", "A20260064129", "109", 0⟩, ⟨"§ 20, stk. 1", "A20260064129", "110", 0⟩, ⟨"§ 32, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 33, stk. 1", "A20260064129", "101", 1⟩, ⟨"§ 198, stk. 3", "A20260064129", "176", 0⟩, ⟨"§ 213, stk. 5", "A20260064129", "42", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 13, stk. 6", "A20260064129 § 194", "repealed_para"⟩, ⟨"§ 213, stk. 5", "A20260064129 § 42", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 8, stk. 5", "A20260066229", "15 a", 1⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 58, stk. 4", "A20260066929", "32 a", 0⟩, ⟨"§ 58, stk. 4", "A20260066929", "9", 0⟩, ⟨"§ 70, stk. 1", "A20260066929", "7", 0⟩, ⟨"§ 70, stk. 1", "A20260066929", "9", 2⟩, ⟨"§ 70, stk. 1", "A20260066929", "9", 3⟩, ⟨"§ 70, stk. 1", "A20260066929", "9", 4⟩, ⟨"§ 70, stk. 2", "A20260066929", "9", 2⟩, ⟨"§ 70, stk. 2", "A20260066929", "9", 3⟩, ⟨"§ 70, stk. 2", "A20260066929", "9", 4⟩, ⟨"§ 70, stk. 2", "A20260066929", "6", 1⟩, ⟨"§ 70, stk. 2", "A20260066929", "6", 3⟩, ⟨"§ 70, stk. 3", "A20260066929", "9", 3⟩, ⟨"§ 70, stk. 3", "A20260066929", "9", 4⟩, ⟨"§ 71, stk. 1", "A20260066929", "70", 0⟩, ⟨"§ 71, stk. 1", "A20260066929", "9", 2⟩, ⟨"§ 71, stk. 1", "A20260066929", "9", 4⟩, ⟨"§ 71, stk. 2", "A20260066929", "70", 0⟩, ⟨"§ 71, stk. 2", "A20260066929", "9", 3⟩, ⟨"§ 72, stk. 1", "A20260066929", "9", 2⟩, ⟨"§ 72, stk. 1", "A20260066929", "9", 3⟩, ⟨"§ 72, stk. 1", "A20260066929", "9", 4⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := [⟨"§ 71, stk. 1", "A20260066929 § 70", "missing_para"⟩, ⟨"§ 71, stk. 2", "A20260066929 § 70", "missing_para"⟩]
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 145, stk. 1", "A20260068029", "32", 1⟩, ⟨"§ 145, stk. 1", "A20260068029", "33", 0⟩, ⟨"§ 145, stk. 1", "A20260068029", "39", 0⟩, ⟨"§ 145, stk. 1", "A20260068029", "46", 0⟩, ⟨"§ 145, stk. 1", "A20260068029", "52", 1⟩, ⟨"§ 145, stk. 1", "A20260068029", "97", 2⟩, ⟨"§ 145, stk. 1", "A20260068029", "100", 1⟩, ⟨"§ 145, stk. 1", "A20260068029", "104", 2⟩, ⟨"§ 145, stk. 1", "A20260068029", "104", 3⟩, ⟨"§ 145, stk. 1", "A20260068029", "104", 4⟩, ⟨"§ 145, stk. 1", "A20260068029", "104", 5⟩, ⟨"§ 145, stk. 1", "A20260068029", "114", 0⟩, ⟨"§ 145, stk. 1", "A20260068029", "116", 0⟩, ⟨"§ 145, stk. 1", "A20260068029", "120", 0⟩, ⟨"§ 145, stk. 1", "A20260068029", "111", 0⟩, ⟨"§ 145, stk. 1", "A20260068029", "112", 3⟩, ⟨"§ 153, stk. 1", "A20260068029", "52 a", 1⟩, ⟨"§ 156, stk. 1", "A20260068029", "9 a", 0⟩, ⟨"§ 156, stk. 2", "A20260068029", "9 a", 0⟩, ⟨"§ 156, stk. 4", "A20260068029", "9 a", 0⟩, ⟨"§ 172 a, stk. 1", "A20260068029", "9 a", 0⟩, ⟨"§ 172 c, stk. 1", "A20260068029", "9 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := [⟨"§ 145, stk. 1", "A20260068029 § 32", "repealed_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 33", "repealed_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 39", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 46", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 97", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 100", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 104", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 104", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 104", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 104", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 114", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 116", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 120", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 111", "missing_para"⟩, ⟨"§ 145, stk. 1", "A20260068029 § 112", "missing_para"⟩]
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 22, stk. 4", "A20260087029", "12", 2⟩, ⟨"§ 52, stk. 4", "A20260087029", "12", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 191, stk. 4", "A20260094029", "18 a", 7⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 62, stk. 2", "A20260095329", "36", 0⟩, ⟨"§ 194, stk. 2", "A20260095329", "42 a", 0⟩, ⟨"§ 203, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 203, stk. 1", "A20260095329", "8", 0⟩, ⟨"§ 203, stk. 1", "A20260095329", "9 b", 0⟩, ⟨"§ 203, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 203, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 203, stk. 1", "A20260095329", "9 c", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 62, stk. 2", "A20260098229", "78", 1⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.A20260064229
