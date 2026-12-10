import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.A20240102129
import DkLaw.D.A20260044229
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260097529

namespace DkLaw.C.B20260118505
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 13", "A20240025429", "32", 1⟩, ⟨"§ 13", "A20240025429", "32", 6⟩, ⟨"§ 13", "A20240025429", "39", 2⟩, ⟨"§ 13", "A20240025429", "45", 3⟩, ⟨"§ 13", "A20240025429", "49", 2⟩, ⟨"§ 13", "A20240025429", "50", 0⟩, ⟨"§ 13", "A20240025429", "52", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 13", "A20240028029", "18", 2⟩, ⟨"§ 13", "A20240028029", "21", 0⟩, ⟨"§ 13", "A20240028029", "39", 0⟩, ⟨"§ 13", "A20240028029", "47", 1⟩, ⟨"§ 13", "A20240028029", "182", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 13", "A20240102129", "6", 3⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 3", "A20260044229", "7", 1⟩, ⟨"§ 3", "A20260044229", "9", 1⟩, ⟨"§ 3", "A20260044229", "9", 3⟩, ⟨"§ 3", "A20260044229", "9", 5⟩, ⟨"§ 3", "A20260044229", "59", 1⟩, ⟨"§ 3", "A20260044229", "59", 3⟩, ⟨"§ 3", "A20260044229", "63 a", 7⟩, ⟨"§ 3", "A20260044229", "66", 1⟩, ⟨"§ 3", "A20260044229", "66", 6⟩, ⟨"§ 4", "A20260044229", "73", 0⟩, ⟨"§ 4", "A20260044229", "14", 5⟩, ⟨"§ 4", "A20260044229", "14 a", 2⟩, ⟨"§ 6", "A20260044229", "45", 6⟩, ⟨"§ 6", "A20260044229", "55", 5⟩, ⟨"§ 7", "A20260044229", "85 c", 3⟩, ⟨"§ 7", "A20260044229", "85 c", 4⟩, ⟨"§ 7", "A20260044229", "85 c", 5⟩, ⟨"§ 7", "A20260044229", "85 c", 6⟩, ⟨"§ 7", "A20260044229", "85 c", 7⟩, ⟨"§ 7", "A20260044229", "85 c", 8⟩, ⟨"§ 7", "A20260044229", "85 c", 9⟩, ⟨"§ 7", "A20260044229", "85 c", 14⟩, ⟨"§ 7", "A20260044229", "85 c", 10⟩, ⟨"§ 7", "A20260044229", "85 c", 16⟩, ⟨"§ 7", "A20260044229", "85 c", 17⟩, ⟨"§ 7", "A20260044229", "85 c", 18⟩, ⟨"§ 8", "A20260044229", "8 c", 2⟩, ⟨"§ 8", "A20260044229", "8 c", 3⟩, ⟨"§ 8", "A20260044229", "9", 1⟩, ⟨"§ 8", "A20260044229", "9 a", 2⟩, ⟨"§ 8", "A20260044229", "9", 5⟩, ⟨"§ 8", "A20260044229", "9 a", 1⟩, ⟨"§ 8", "A20260044229", "10", 0⟩, ⟨"§ 8", "A20260044229", "14 a", 2⟩, ⟨"§ 8", "A20260044229", "14 g", 2⟩, ⟨"§ 10", "A20260044229", "59 a", 4⟩, ⟨"§ 10", "A20260044229", "59 a", 5⟩, ⟨"§ 10", "A20260044229", "59 e", 0⟩, ⟨"§ 11", "A20260044229", "22 g", 0⟩, ⟨"§ 12", "A20260044229", "35", 1⟩, ⟨"§ 12", "A20260044229", "35", 0⟩, ⟨"§ 12", "A20260044229", "36", 0⟩, ⟨"§ 12", "A20260044229", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "73", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := [⟨"§ 3", "A20260044229 § 9, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3", "A20260044229 § 9, stk. 5", "stk_out_of_range"⟩, ⟨"§ 3", "A20260044229 § 59, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3", "A20260044229 § 63 a", "missing_para"⟩, ⟨"§ 3", "A20260044229 § 66, stk. 6", "stk_out_of_range"⟩, ⟨"§ 6", "A20260044229 § 45, stk. 6", "stk_out_of_range"⟩, ⟨"§ 6", "A20260044229 § 55, stk. 5", "stk_out_of_range"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 7", "A20260044229 § 85 c", "missing_para"⟩, ⟨"§ 8", "A20260044229 § 8 c", "missing_para"⟩, ⟨"§ 8", "A20260044229 § 8 c", "missing_para"⟩, ⟨"§ 8", "A20260044229 § 9 a", "missing_para"⟩, ⟨"§ 8", "A20260044229 § 9, stk. 5", "stk_out_of_range"⟩, ⟨"§ 8", "A20260044229 § 9 a", "missing_para"⟩, ⟨"§ 8", "A20260044229 § 14 g", "missing_para"⟩, ⟨"§ 10", "A20260044229 § 59 a", "missing_para"⟩, ⟨"§ 10", "A20260044229 § 59 a", "missing_para"⟩, ⟨"§ 10", "A20260044229 § 59 e", "missing_para"⟩, ⟨"§ 11", "A20260044229 § 22 g", "missing_para"⟩]
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 13", "A20260079329", "13 a", 4⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 13", "A20260080829", "88", 5⟩, ⟨"§ 13", "A20260080829", "100 a", 3⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 13", "A20260097529", "29", 3⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.B20260118505
