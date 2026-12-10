import DkLaw.Basic
import DkLaw.D.A20190042629
import DkLaw.D.A20190077429
import DkLaw.D.A20210128429
import DkLaw.D.A20210183629
import DkLaw.D.A20230001229
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20240090729
import DkLaw.D.A20240124429
import DkLaw.D.A20250001729
import DkLaw.D.A20250118429
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20250150029
import DkLaw.D.A20260042729
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829
import DkLaw.D.A20260064229
import DkLaw.D.A20260079329
import DkLaw.D.A20260080729
import DkLaw.D.A20260080829
import DkLaw.D.A20260084929
import DkLaw.D.A20260097029
import DkLaw.D.A20260097629
import DkLaw.D.A20260098429

namespace DkLaw.C.A20240124329
open DkLaw

def extRefs_A20190042629_0 : List ExtParaRef := [⟨"§ 15 a, stk. 2", "A20190042629", "36", 0⟩, ⟨"§ 15 a, stk. 2", "A20190042629", "43", 0⟩, ⟨"§ 15 a, stk. 2", "A20190042629", "59", 0⟩]
def expectedExtFaults_A20190042629_0 : List ParaFault := []
theorem ext_verified_A20190042629_0 : checkExtParaRefsTo DkLaw.D.A20190042629.law extRefs_A20190042629_0 = expectedExtFaults_A20190042629_0 := by decide +kernel

def extRefs_A20190077429_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20190077429", "46", 2⟩]
def expectedExtFaults_A20190077429_0 : List ParaFault := []
theorem ext_verified_A20190077429_0 : checkExtParaRefsTo DkLaw.D.A20190077429.law extRefs_A20190077429_0 = expectedExtFaults_A20190077429_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 5 a, stk. 2", "A20210128429", "20", 0⟩, ⟨"§ 12, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 15 a, stk. 6", "A20210128429", "20", 0⟩, ⟨"§ 15 b, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 15 b, stk. 4", "A20210128429", "20", 0⟩, ⟨"§ 15 b, stk. 5", "A20210128429", "20", 0⟩, ⟨"§ 16, stk. 1", "A20210128429", "20", 0⟩, ⟨"§ 16, stk. 2", "A20210128429", "20", 0⟩, ⟨"§ 16, stk. 4", "A20210128429", "20", 0⟩, ⟨"§ 18, stk. 5", "A20210128429", "20", 0⟩, ⟨"§ 22 f, stk. 2", "A20210128429", "20", 0⟩, ⟨"§ 25 a, stk. 6", "A20210128429", "20", 0⟩, ⟨"§ 29, stk. 3", "A20210128429", "20", 0⟩, ⟨"§ 42 a, stk. 4", "A20210128429", "20", 0⟩, ⟨"§ 49 a, stk. 3", "A20210128429", "6", 0⟩, ⟨"§ 49 a, stk. 3", "A20210128429", "8 c", 0⟩, ⟨"§ 49 c", "A20210128429", "6", 0⟩, ⟨"§ 49 c", "A20210128429", "8 c", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 18, stk. 5", "A20210183629", "22 b", 0⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20230001229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20230001229", "2", 0⟩, ⟨"§ 11 a, stk. 3", "A20230001229", "2", 0⟩, ⟨"§ 25, stk. 3", "A20230001229", "3", 0⟩, ⟨"§ 25, stk. 3", "A20230001229", "4", 0⟩, ⟨"§ 25, stk. 3", "A20230001229", "4 a", 0⟩, ⟨"§ 25, stk. 3", "A20230001229", "5", 0⟩, ⟨"§ 25, stk. 4", "A20230001229", "4", 2⟩, ⟨"§ 29 a, stk. 3", "A20230001229", "4", 0⟩, ⟨"§ 29 a, stk. 3", "A20230001229", "4 a", 0⟩, ⟨"§ 29 a, stk. 3", "A20230001229", "5", 0⟩, ⟨"§ 29 a, stk. 4", "A20230001229", "4", 2⟩, ⟨"§ 30 b, stk. 2", "A20230001229", "30", 0⟩, ⟨"§ 30 b, stk. 2", "A20230001229", "15", 7⟩, ⟨"§ 30 b, stk. 2", "A20230001229", "30", 1⟩, ⟨"§ 30 b, stk. 2", "A20230001229", "16", 0⟩, ⟨"§ 41, stk. 1", "A20230001229", "10", 0⟩, ⟨"§ 41 a, stk. 1", "A20230001229", "10", 0⟩, ⟨"§ 41 a, stk. 2", "A20230001229", "10", 0⟩, ⟨"§ 53, stk. 1", "A20230001229", "3", 0⟩, ⟨"§ 53, stk. 1", "A20230001229", "5", 0⟩, ⟨"§ 53, stk. 1", "A20230001229", "4", 1⟩, ⟨"§ 53 a, stk. 3", "A20230001229", "3", 0⟩, ⟨"§ 53 a, stk. 3", "A20230001229", "5", 0⟩, ⟨"§ 53 a, stk. 3", "A20230001229", "4", 1⟩]
def expectedExtFaults_A20230001229_0 : List ParaFault := []
theorem ext_verified_A20230001229_0 : checkExtParaRefsTo DkLaw.D.A20230001229.law extRefs_A20230001229_0 = expectedExtFaults_A20230001229_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 38, stk. 6", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 15 a, stk. 1", "A20240046029", "25 a", 1⟩, ⟨"§ 15 a, stk. 1", "A20240046029", "25 a", 3⟩, ⟨"§ 15 a, stk. 1", "A20240046029", "25 a", 8⟩, ⟨"§ 15 c, stk. 5", "A20240046029", "1", 0⟩, ⟨"§ 15 d, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 15 d, stk. 1", "A20240046029", "2", 1⟩, ⟨"§ 15 d, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 15 d, stk. 3", "A20240046029", "1", 0⟩, ⟨"§ 19 a", "A20240046029", "1", 0⟩, ⟨"§ 49, stk. 1", "A20240046029", "2", 0⟩, ⟨"§ 49, stk. 1", "A20240046029", "5 a", 0⟩, ⟨"§ 49, stk. 1", "A20240046029", "5 d", 0⟩, ⟨"§ 49, stk. 1", "A20240046029", "2", 1⟩, ⟨"§ 49, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 53 b, stk. 2", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 14 b, stk. 1", "A20240090729", "13", 2⟩, ⟨"§ 14 b, stk. 1", "A20240090729", "15", 0⟩, ⟨"§ 19, stk. 5", "A20240090729", "6", 0⟩, ⟨"§ 19, stk. 5", "A20240090729", "8", 0⟩, ⟨"§ 19, stk. 5", "A20240090729", "9", 0⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 14 b, stk. 2", "A20240124429", "8 a", 2⟩, ⟨"§ 14 b, stk. 2", "A20240124429", "8 b", 0⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 14 a, stk. 3", "A20250001729", "2", 1⟩, ⟨"§ 14 a, stk. 7", "A20250001729", "7 a", 0⟩, ⟨"§ 14 a, stk. 8", "A20250001729", "7 a", 0⟩, ⟨"§ 14 a, stk. 9", "A20250001729", "7 a", 0⟩, ⟨"§ 14 a, stk. 9", "A20250001729", "2", 1⟩, ⟨"§ 14 a, stk. 10", "A20250001729", "7 a", 0⟩, ⟨"§ 30, stk. 1", "A20250001729", "41", 1⟩, ⟨"§ 30, stk. 1", "A20250001729", "7 a", 0⟩, ⟨"§ 41, stk. 1", "A20250001729", "7 a", 0⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := [⟨"§ 30, stk. 1", "A20250001729 § 41", "missing_para"⟩]
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

def extRefs_A20250118429_0 : List ExtParaRef := [⟨"§ 22 b, stk. 1", "A20250118429", "18", 0⟩]
def expectedExtFaults_A20250118429_0 : List ParaFault := []
theorem ext_verified_A20250118429_0 : checkExtParaRefsTo DkLaw.D.A20250118429.law extRefs_A20250118429_0 = expectedExtFaults_A20250118429_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 22 f, stk. 7", "A20250122829", "26", 2⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 57, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 61, stk. 2", "A20250129829", "752", 1⟩, ⟨"§ 61, stk. 2", "A20250129829", "895", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 15 c, stk. 5", "A20250150029", "33", 1⟩, ⟨"§ 20, stk. 6", "A20250150029", "33", 1⟩, ⟨"§ 49, stk. 2", "A20250150029", "30", 0⟩, ⟨"§ 49, stk. 2", "A20250150029", "31", 0⟩, ⟨"§ 51, stk. 4", "A20250150029", "16 a", 0⟩, ⟨"§ 51 a, stk. 2", "A20250150029", "16 a", 0⟩, ⟨"§ 56, stk. 4", "A20250150029", "13", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 3", "A20260042729", "89", 0⟩, ⟨"§ 17, stk. 1", "A20260042729", "14", 0⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 11 a, stk. 1", "A20260043229", "30", 1⟩, ⟨"§ 11 a, stk. 1", "A20260043229", "30", 4⟩, ⟨"§ 11 a, stk. 1", "A20260043229", "30", 5⟩, ⟨"§ 11 a, stk. 1", "A20260043229", "30", 6⟩, ⟨"§ 11 a, stk. 1", "A20260043229", "30", 8⟩, ⟨"§ 11 a, stk. 1", "A20260043229", "30", 9⟩, ⟨"§ 12, stk. 1", "A20260043229", "30", 1⟩, ⟨"§ 12, stk. 1", "A20260043229", "30", 4⟩, ⟨"§ 12, stk. 1", "A20260043229", "30", 5⟩, ⟨"§ 12, stk. 1", "A20260043229", "30", 6⟩, ⟨"§ 12, stk. 1", "A20260043229", "30", 8⟩, ⟨"§ 12, stk. 1", "A20260043229", "30", 9⟩, ⟨"§ 12, stk. 1", "A20260043229", "50", 0⟩, ⟨"§ 12, stk. 1", "A20260043229", "51", 0⟩, ⟨"§ 13, stk. 1", "A20260043229", "30", 1⟩, ⟨"§ 13, stk. 1", "A20260043229", "30", 4⟩, ⟨"§ 13, stk. 1", "A20260043229", "30", 5⟩, ⟨"§ 13, stk. 1", "A20260043229", "30", 6⟩, ⟨"§ 13, stk. 1", "A20260043229", "30", 8⟩, ⟨"§ 13, stk. 1", "A20260043229", "30", 9⟩, ⟨"§ 51, stk. 1", "A20260043229", "30", 1⟩, ⟨"§ 51, stk. 1", "A20260043229", "30", 4⟩, ⟨"§ 51, stk. 1", "A20260043229", "30", 5⟩, ⟨"§ 51, stk. 1", "A20260043229", "30", 6⟩, ⟨"§ 51, stk. 1", "A20260043229", "30", 8⟩, ⟨"§ 51, stk. 1", "A20260043229", "30", 9⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260046829", "9", 0⟩, ⟨"§ 12, stk. 1", "A20260046829", "11", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 19, stk. 2", "A20260064229", "87", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 25 a, stk. 7", "A20260079329", "14", 0⟩, ⟨"§ 25 a, stk. 7", "A20260079329", "15", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 25 a, stk. 7", "A20260079329 § 15", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 49 b, stk. 1", "A20260080729", "4", 0⟩, ⟨"§ 49 b, stk. 1", "A20260080729", "7", 0⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 49 a, stk. 4", "A20260080829", "77 a", 1⟩, ⟨"§ 49 a, stk. 5", "A20260080829", "77 a", 1⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260084929", "4", 0⟩, ⟨"§ 12, stk. 1", "A20260084929", "4", 2⟩, ⟨"§ 15 a, stk. 1", "A20260084929", "4", 0⟩, ⟨"§ 15 a, stk. 2", "A20260084929", "4", 0⟩, ⟨"§ 15 a, stk. 3", "A20260084929", "34", 6⟩, ⟨"§ 15 a, stk. 4", "A20260084929", "18", 0⟩, ⟨"§ 15 c, stk. 3", "A20260084929", "4", 0⟩, ⟨"§ 15 c, stk. 3", "A20260084929", "4", 2⟩, ⟨"§ 19 d, stk. 1", "A20260084929", "4", 2⟩, ⟨"§ 30 b, stk. 1", "A20260084929", "4", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1 a, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 5 a, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 16, stk. 1", "A20260097029", "1 a", 0⟩, ⟨"§ 29 b", "A20260097029", "33 c", 4⟩, ⟨"§ 29 b", "A20260097029", "33 c", 8⟩, ⟨"§ 29 b", "A20260097029", "33 d", 3⟩, ⟨"§ 29 b", "A20260097029", "33 d", 5⟩, ⟨"§ 29 b", "A20260097029", "33 e", 2⟩, ⟨"§ 49 c", "A20260097029", "15 f", 3⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 19, stk. 2", "A20260097629", "2 a", 0⟩, ⟨"§ 19, stk. 2", "A20260097629", "2 b", 0⟩, ⟨"§ 19, stk. 4", "A20260097629", "17 s", 0⟩, ⟨"§ 29 b", "A20260097629", "9", 1⟩, ⟨"§ 29 b", "A20260097629", "11", 0⟩, ⟨"§ 29 b", "A20260097629", "11 a", 0⟩, ⟨"§ 29 b", "A20260097629", "12", 0⟩, ⟨"§ 29 b", "A20260097629", "13", 0⟩, ⟨"§ 29 b", "A20260097629", "14 b", 1⟩, ⟨"§ 29 b", "A20260097629", "14 e", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 41, stk. 1", "A20260098429", "13 h", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20240124329
