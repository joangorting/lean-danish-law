import DkLaw.Basic
import DkLaw.D.A20110090329
import DkLaw.D.A20190092829
import DkLaw.D.A20200012129
import DkLaw.D.A20210079429
import DkLaw.D.A20210128429
import DkLaw.D.A20220034130
import DkLaw.D.A20230067830
import DkLaw.D.A20230118129
import DkLaw.D.A20240124329
import DkLaw.D.A20240165130
import DkLaw.D.A20250125429
import DkLaw.D.A20250129429
import DkLaw.D.A20260020729
import DkLaw.D.A20260038729
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260095329
import DkLaw.D.A20260097029
import DkLaw.D.A20260102429

namespace DkLaw.C.A20250099529
open DkLaw

def extRefs_A20110090329_0 : List ExtParaRef := [⟨"§ 57", "A20110090329", "68", 1⟩]
def expectedExtFaults_A20110090329_0 : List ParaFault := []
theorem ext_verified_A20110090329_0 : checkExtParaRefsTo DkLaw.D.A20110090329.law extRefs_A20110090329_0 = expectedExtFaults_A20110090329_0 := by decide +kernel

def extRefs_A20190092829_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20190092829", "26", 0⟩, ⟨"§ 62", "A20190092829", "112", 0⟩]
def expectedExtFaults_A20190092829_0 : List ParaFault := []
theorem ext_verified_A20190092829_0 : checkExtParaRefsTo DkLaw.D.A20190092829.law extRefs_A20190092829_0 = expectedExtFaults_A20190092829_0 := by decide +kernel

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 47 a, stk. 3", "A20200012129", "2", 1⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := []
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 60, stk. 1", "A20210079429", "58", 0⟩, ⟨"§ 60, stk. 2", "A20210079429", "62", 4⟩, ⟨"§ 60, stk. 3", "A20210079429", "58", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20210128429", "7", 0⟩, ⟨"§ 8, stk. 1", "A20210128429", "8 a", 1⟩, ⟨"§ 8, stk. 1", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20220034130", "1", 5⟩, ⟨"§ 11, stk. 2", "A20220034130", "6", 1⟩, ⟨"§ 11, stk. 2", "A20220034130", "38", 0⟩, ⟨"§ 11, stk. 2", "A20220034130", "45", 0⟩, ⟨"§ 12, stk. 6", "A20220034130", "1", 5⟩, ⟨"§ 13, stk. 1", "A20220034130", "1", 5⟩, ⟨"§ 14, stk. 4", "A20220034130", "1", 5⟩, ⟨"§ 14, stk. 5", "A20220034130", "1", 5⟩, ⟨"§ 14, stk. 6", "A20220034130", "1", 5⟩, ⟨"§ 23, stk. 2", "A20220034130", "1", 5⟩, ⟨"§ 23, stk. 3", "A20220034130", "1", 5⟩, ⟨"§ 39, stk. 2", "A20220034130", "1", 5⟩, ⟨"§ 39, stk. 3", "A20220034130", "1", 5⟩, ⟨"§ 45", "A20220034130", "50", 0⟩, ⟨"§ 45", "A20220034130", "51", 0⟩, ⟨"§ 60 a, stk. 1", "A20220034130", "85 b", 0⟩, ⟨"§ 64 e", "A20220034130", "1", 5⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := [⟨"§ 60 a, stk. 1", "A20220034130 § 85 b", "missing_para"⟩]
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20230067830_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20230067830", "53", 0⟩, ⟨"§ 4, stk. 3", "A20230067830", "46", 0⟩, ⟨"§ 17, stk. 1", "A20230067830", "46", 0⟩]
def expectedExtFaults_A20230067830_0 : List ParaFault := []
theorem ext_verified_A20230067830_0 : checkExtParaRefsTo DkLaw.D.A20230067830.law extRefs_A20230067830_0 = expectedExtFaults_A20230067830_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20230118129", "5", 0⟩, ⟨"§ 8, stk. 3", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 47 a, stk. 1", "A20240124329", "10 a", 0⟩, ⟨"§ 47 a, stk. 1", "A20240124329", "12 a", 0⟩, ⟨"§ 47 a, stk. 1", "A20240124329", "29 a", 0⟩, ⟨"§ 47 a, stk. 2", "A20240124329", "16", 1⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 12, stk. 6", "A20240165130", "47", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 64 e", "A20250125429", "36", 2⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5 a, stk. 7", "A20250129429", "101 a", 1⟩, ⟨"§ 5 a, stk. 7", "A20250129429", "114 c", 3⟩, ⟨"§ 5 a, stk. 7", "A20250129429", "114 d", 0⟩, ⟨"§ 5 a, stk. 7", "A20250129429", "114 g", 0⟩, ⟨"§ 5 a, stk. 7", "A20250129429", "114 e", 0⟩, ⟨"§ 5 a, stk. 7", "A20250129429", "114 j", 1⟩, ⟨"§ 53, stk. 2", "A20250129429", "101 a", 1⟩, ⟨"§ 53, stk. 2", "A20250129429", "114 c", 3⟩, ⟨"§ 53, stk. 2", "A20250129429", "114 d", 0⟩, ⟨"§ 53, stk. 2", "A20250129429", "114 e", 0⟩, ⟨"§ 53, stk. 2", "A20250129429", "114 g", 0⟩, ⟨"§ 53, stk. 2", "A20250129429", "114 j", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20260020729", "110", 2⟩, ⟨"§ 13, stk. 1", "A20260020729", "5", 2⟩, ⟨"§ 24 a, stk. 1", "A20260020729", "1", 0⟩, ⟨"§ 24 a, stk. 1", "A20260020729", "3", 2⟩, ⟨"§ 24 a, stk. 1", "A20260020729", "3", 4⟩, ⟨"§ 24 a, stk. 1", "A20260020729", "3", 5⟩, ⟨"§ 24 a, stk. 1", "A20260020729", "3", 6⟩, ⟨"§ 24 a, stk. 1", "A20260020729", "5", 3⟩, ⟨"§ 24 a, stk. 1", "A20260020729", "5", 4⟩, ⟨"§ 24 a, stk. 1", "A20260020729", "5", 5⟩, ⟨"§ 24 b, stk. 1", "A20260020729", "3", 2⟩, ⟨"§ 24 b, stk. 1", "A20260020729", "3", 4⟩, ⟨"§ 24 b, stk. 1", "A20260020729", "3", 5⟩, ⟨"§ 24 b, stk. 1", "A20260020729", "3", 6⟩, ⟨"§ 24 b, stk. 1", "A20260020729", "5", 3⟩, ⟨"§ 24 b, stk. 1", "A20260020729", "5", 4⟩, ⟨"§ 24 b, stk. 1", "A20260020729", "5", 5⟩, ⟨"§ 24 b, stk. 7", "A20260020729", "3", 4⟩, ⟨"§ 24 b, stk. 7", "A20260020729", "3", 5⟩, ⟨"§ 24 b, stk. 7", "A20260020729", "3", 6⟩, ⟨"§ 24 h, stk. 1", "A20260020729", "3", 4⟩, ⟨"§ 24 h, stk. 1", "A20260020729", "3", 5⟩, ⟨"§ 24 h, stk. 1", "A20260020729", "3", 6⟩, ⟨"§ 39, stk. 2", "A20260020729", "5", 2⟩, ⟨"§ 39, stk. 3", "A20260020729", "5", 2⟩, ⟨"§ 56 a, stk. 2", "A20260020729", "51", 2⟩, ⟨"§ 56 a, stk. 5", "A20260020729", "3", 4⟩, ⟨"§ 56 a, stk. 5", "A20260020729", "3", 5⟩, ⟨"§ 56 a, stk. 5", "A20260020729", "3", 6⟩, ⟨"§ 59, stk. 4", "A20260020729", "51", 2⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"§ 7 a, stk. 1", "A20260038729", "2 a", 3⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2 a, stk. 3", "A20260064129", "96", 0⟩, ⟨"§ 12, stk. 4", "A20260064129", "96", 0⟩, ⟨"§ 12, stk. 6", "A20260064129", "108", 0⟩, ⟨"§ 13, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 22, stk. 3", "A20260064129", "96", 0⟩, ⟨"§ 24 d, stk. 3", "A20260064129", "85", 0⟩, ⟨"§ 24 e, stk. 4", "A20260064129", "85", 0⟩, ⟨"§ 24 f, stk. 1", "A20260064129", "6", 2⟩, ⟨"§ 39, stk. 2", "A20260064129", "108", 0⟩, ⟨"§ 39, stk. 3", "A20260064129", "108", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 7 a, stk. 1", "A20260064229", "38", 6⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 73 a", "A20260068029", "64 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 8, stk. 5", "A20260079329", "36", 0⟩, ⟨"§ 8, stk. 5", "A20260079329", "40 a", 0⟩, ⟨"§ 8, stk. 5", "A20260079329", "42", 0⟩, ⟨"§ 8, stk. 5", "A20260079329", "43", 0⟩, ⟨"§ 42 a, stk. 1", "A20260079329", "25 b", 0⟩, ⟨"§ 42 a, stk. 2", "A20260079329", "25 b", 0⟩, ⟨"§ 42 a, stk. 3", "A20260079329", "25 b", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 65", "A20260095329", "7", 0⟩, ⟨"§ 65", "A20260095329", "8", 0⟩, ⟨"§ 65", "A20260095329", "9 b", 0⟩, ⟨"§ 65", "A20260095329", "9 c", 1⟩, ⟨"§ 65", "A20260095329", "9", 1⟩, ⟨"§ 65", "A20260095329", "9 c", 0⟩, ⟨"§ 65", "A20260095329", "9 e", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20260097029", "72 d", 0⟩, ⟨"§ 8, stk. 1", "A20260097029", "14 e", 0⟩, ⟨"§ 48 a, stk. 1", "A20260097029", "39 b", 0⟩, ⟨"§ 56, stk. 1", "A20260097029", "72 d", 0⟩, ⟨"§ 56, stk. 1", "A20260097029", "49", 1⟩, ⟨"§ 56, stk. 2", "A20260097029", "72 d", 0⟩, ⟨"§ 56, stk. 2", "A20260097029", "49", 1⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 5 a, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 5 a, stk. 4", "A20260102429", "2", 1⟩, ⟨"§ 5 a, stk. 7", "A20260102429", "2 b", 1⟩, ⟨"§ 53, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 53, stk. 2", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.A20250099529
