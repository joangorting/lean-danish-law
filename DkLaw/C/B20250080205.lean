import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20180170530
import DkLaw.D.A20240028029
import DkLaw.D.A20240102129
import DkLaw.D.A20250099529
import DkLaw.D.A20250103829
import DkLaw.D.A20250125429
import DkLaw.D.A20260020729
import DkLaw.D.A20260044829
import DkLaw.D.A20260045329
import DkLaw.D.A20260046629
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260095329
import DkLaw.D.A20260097029
import DkLaw.D.B20230121605

namespace DkLaw.C.B20250080205
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 78, stk. 1", "A20120010129", "5", 0⟩, ⟨"§ 78, stk. 1", "A20120010129", "6", 0⟩, ⟨"§ 78, stk. 2", "A20120010129", "12", 0⟩, ⟨"§ 78, stk. 3", "A20120010129", "13", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 19", "A20180170530", "54 b", 0⟩, ⟨"§ 20, stk. 1", "A20180170530", "54 b", 0⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := [⟨"§ 19", "A20180170530 § 54 b", "missing_para"⟩, ⟨"§ 20, stk. 1", "A20180170530 § 54 b", "missing_para"⟩]
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 19", "A20240028029", "202", 0⟩, ⟨"§ 23", "A20240028029", "202", 0⟩, ⟨"§ 33, stk. 1", "A20240028029", "194", 0⟩, ⟨"§ 33, stk. 1", "A20240028029", "200", 0⟩, ⟨"§ 33, stk. 3", "A20240028029", "48", 0⟩, ⟨"§ 45, stk. 1", "A20240028029", "194", 0⟩, ⟨"§ 45, stk. 1", "A20240028029", "200", 0⟩, ⟨"§ 45, stk. 3", "A20240028029", "194", 0⟩, ⟨"§ 45, stk. 3", "A20240028029", "200", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 16", "A20240102129", "7", 0⟩, ⟨"§ 16", "A20240102129", "8", 0⟩, ⟨"§ 16", "A20240102129", "10", 0⟩, ⟨"§ 16", "A20240102129", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20240102129", "13", 3⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 19", "A20250099529", "64 d", 3⟩, ⟨"§ 19", "A20250099529", "75", 4⟩, ⟨"§ 52, stk. 2", "A20250099529", "75", 0⟩, ⟨"§ 52, stk. 3", "A20250099529", "75", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20250103829", "99", 2⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 52, stk. 2", "A20250125429", "19", 4⟩, ⟨"Indledning (hjemmel)", "A20250125429", "19", 4⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 19", "A20260020729", "62", 0⟩, ⟨"§ 51, stk. 3", "A20260020729", "62", 0⟩, ⟨"§ 52, stk. 2", "A20260020729", "74", 5⟩, ⟨"§ 52, stk. 3", "A20260020729", "62", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "64", 1⟩, ⟨"Indledning (hjemmel)", "A20260020729", "75", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260044829_0 : List ExtParaRef := [⟨"§ 13", "A20260044829", "2 e", 3⟩]
def expectedExtFaults_A20260044829_0 : List ParaFault := []
theorem ext_verified_A20260044829_0 : checkExtParaRefsTo DkLaw.D.A20260044829.law extRefs_A20260044829_0 = expectedExtFaults_A20260044829_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 6", "A20260045329", "23 f", 0⟩, ⟨"§ 6", "A20260045329", "24 a", 2⟩, ⟨"§ 6", "A20260045329", "45", 3⟩, ⟨"§ 7, stk. 1", "A20260045329", "45", 5⟩, ⟨"§ 7, stk. 1", "A20260045329", "21", 0⟩, ⟨"§ 7, stk. 1", "A20260045329", "23 a", 0⟩, ⟨"§ 7, stk. 1", "A20260045329", "23 b", 0⟩, ⟨"§ 7, stk. 1", "A20260045329", "23 g", 0⟩, ⟨"§ 7, stk. 1", "A20260045329", "24 f", 0⟩, ⟨"§ 7, stk. 1", "A20260045329", "24 g", 0⟩, ⟨"§ 7, stk. 1", "A20260045329", "23 c", 0⟩, ⟨"§ 7, stk. 3", "A20260045329", "21", 0⟩, ⟨"§ 7, stk. 6", "A20260045329", "45", 4⟩, ⟨"§ 7, stk. 6", "A20260045329", "45", 8⟩, ⟨"§ 7, stk. 6", "A20260045329", "45", 9⟩, ⟨"§ 8, stk. 1", "A20260045329", "45", 4⟩, ⟨"§ 8, stk. 1", "A20260045329", "16", 1⟩, ⟨"§ 8, stk. 1", "A20260045329", "16", 8⟩, ⟨"§ 8, stk. 1", "A20260045329", "21", 2⟩, ⟨"§ 8, stk. 2", "A20260045329", "4", 0⟩, ⟨"§ 8, stk. 2", "A20260045329", "10", 0⟩, ⟨"§ 9, stk. 1", "A20260045329", "45", 8⟩, ⟨"§ 9, stk. 2", "A20260045329", "45", 4⟩, ⟨"§ 9, stk. 2", "A20260045329", "45", 5⟩, ⟨"§ 9, stk. 2", "A20260045329", "45", 8⟩, ⟨"§ 9, stk. 3", "A20260045329", "4", 0⟩, ⟨"§ 10, stk. 1", "A20260045329", "45", 9⟩, ⟨"§ 11, stk. 1", "A20260045329", "45", 9⟩, ⟨"§ 12", "A20260045329", "45", 9⟩, ⟨"§ 12", "A20260045329", "19", 0⟩, ⟨"§ 13", "A20260045329", "45", 9⟩, ⟨"§ 13", "A20260045329", "16", 7⟩, ⟨"§ 13", "A20260045329", "19", 0⟩, ⟨"§ 14", "A20260045329", "19", 0⟩, ⟨"§ 15, stk. 1", "A20260045329", "16", 7⟩, ⟨"§ 15, stk. 1", "A20260045329", "4", 0⟩, ⟨"§ 30, stk. 2", "A20260045329", "45", 9⟩, ⟨"§ 41, stk. 3", "A20260045329", "44", 0⟩, ⟨"§ 43, stk. 1", "A20260045329", "23 f", 0⟩, ⟨"§ 43, stk. 1", "A20260045329", "35", 0⟩, ⟨"§ 43, stk. 1", "A20260045329", "39", 0⟩, ⟨"§ 44, stk. 1", "A20260045329", "16", 0⟩, ⟨"§ 44, stk. 1", "A20260045329", "19", 0⟩, ⟨"§ 44, stk. 3", "A20260045329", "20", 1⟩, ⟨"§ 44, stk. 4", "A20260045329", "19", 4⟩, ⟨"§ 49, stk. 1", "A20260045329", "45", 4⟩, ⟨"§ 49, stk. 1", "A20260045329", "45", 8⟩, ⟨"§ 49, stk. 1", "A20260045329", "45", 9⟩, ⟨"Indledning (hjemmel)", "A20260045329", "47", 1⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260046629_0 : List ExtParaRef := [⟨"§ 17", "A20260046629", "10", 0⟩]
def expectedExtFaults_A20260046629_0 : List ParaFault := []
theorem ext_verified_A20260046629_0 : checkExtParaRefsTo DkLaw.D.A20260046629.law extRefs_A20260046629_0 = expectedExtFaults_A20260046629_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260064129", "109", 0⟩, ⟨"§ 5, stk. 1", "A20260064129", "110", 0⟩, ⟨"§ 5, stk. 2", "A20260064129", "110", 0⟩, ⟨"§ 5, stk. 3", "A20260064129", "109", 0⟩, ⟨"§ 5, stk. 3", "A20260064129", "110", 0⟩, ⟨"§ 19", "A20260064129", "181", 0⟩, ⟨"§ 20, stk. 1", "A20260064129", "181", 3⟩, ⟨"§ 23", "A20260064129", "181", 0⟩, ⟨"§ 31, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 31, stk. 1", "A20260064129", "109", 0⟩, ⟨"§ 31, stk. 1", "A20260064129", "110", 0⟩, ⟨"§ 31, stk. 1", "A20260064129", "176 a", 0⟩, ⟨"§ 31, stk. 1", "A20260064129", "177", 0⟩, ⟨"§ 31, stk. 2", "A20260064129", "109", 3⟩, ⟨"§ 31, stk. 2", "A20260064129", "109", 0⟩, ⟨"§ 31, stk. 2", "A20260064129", "177", 0⟩, ⟨"§ 33, stk. 4", "A20260064129", "109", 0⟩, ⟨"§ 33, stk. 4", "A20260064129", "110", 0⟩, ⟨"§ 54, stk. 6", "A20260064129", "176", 0⟩, ⟨"§ 54, stk. 6", "A20260064129", "176 a", 0⟩, ⟨"§ 56, stk. 2", "A20260064129", "176", 0⟩, ⟨"§ 56, stk. 3", "A20260064129", "176 a", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 19", "A20260064229", "203", 0⟩, ⟨"§ 20, stk. 1", "A20260064229", "203", 3⟩, ⟨"§ 22", "A20260064229", "203", 0⟩, ⟨"§ 23", "A20260064229", "203", 0⟩, ⟨"§ 47, stk. 3", "A20260064229", "32", 5⟩, ⟨"§ 47, stk. 3", "A20260064229", "75", 0⟩, ⟨"§ 47, stk. 3", "A20260064229", "76", 0⟩, ⟨"§ 47, stk. 3", "A20260064229", "87", 0⟩, ⟨"§ 47, stk. 3", "A20260064229", "88", 0⟩, ⟨"§ 54, stk. 6", "A20260064229", "198", 0⟩, ⟨"§ 56, stk. 2", "A20260064229", "198", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 21", "A20260068029", "9 c", 0⟩, ⟨"§ 21", "A20260068029", "9", 0⟩, ⟨"§ 21", "A20260068029", "9 a", 0⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 1⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 2⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 3⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 4⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 5⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 6⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 8⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 9⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 10⟩, ⟨"§ 47, stk. 4", "A20260068029", "9 a", 11⟩, ⟨"Indledning (hjemmel)", "A20260068029", "85", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 19", "A20260079329", "107", 0⟩, ⟨"§ 23", "A20260079329", "107", 0⟩, ⟨"§ 43, stk. 1", "A20260079329", "81", 0⟩, ⟨"§ 43, stk. 1", "A20260079329", "85", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 9, stk. 1", "A20260095329", "8", 0⟩, ⟨"§ 9, stk. 1", "A20260095329", "9 c", 3⟩, ⟨"§ 16", "A20260095329", "17 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 43, stk. 1", "A20260097029", "14", 1⟩, ⟨"§ 43, stk. 1", "A20260097029", "14 a", 0⟩, ⟨"§ 46, stk. 5", "A20260097029", "14", 1⟩, ⟨"§ 46, stk. 5", "A20260097029", "14 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_B20230121605_0 : List ExtParaRef := [⟨"§ 44, stk. 6", "B20230121605", "54", 0⟩]
def expectedExtFaults_B20230121605_0 : List ParaFault := []
theorem ext_verified_B20230121605_0 : checkExtParaRefsTo DkLaw.D.B20230121605.law extRefs_B20230121605_0 = expectedExtFaults_B20230121605_0 := by decide +kernel

end DkLaw.C.B20250080205
